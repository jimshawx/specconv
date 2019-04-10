/*********************************************************************************************************************************
 * Copyright (c) Erik Kunze 1995 - 2002
 *
 * This file is a part of the Spectrum emulator package 'XZX-Pro', and may not be distributed.  The copyright holder makes no
 * representations about the suitability of this software for any purpose.  It is provided "as is" without express or implied
 * warranty. THE CODE MAY NOT BE MODIFIED OR REUSED WITHOUT PERMISSION!
 *
 * THE COPYRIGHT HOLDER DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE, INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS, IN NO EVENT SHALL THE COPYRIGHT HOLDER BE LIABLE FOR ANY SPECIAL, INDIRECT OR CONSEQUENTIAL
 * DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR
 * OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 * Author: Erik Kunze
 ********************************************************************************************************************************/
#ifdef HAVE_CONFIG_H
# include "config.h"
#endif
#ifdef REAL_AUDIO
#ifndef lint
static char ay8912_c[]="$Id: ay8912.c,v 4.22 2001/12/25 13:12:27 erik Rel $";

#endif
#include <stdlib.h>
#include <assert.h>
#include "cpu.h"
#include "debug.h"
#include "resource.h"
#include "util.h"
#include "audio.h"

typedef struct
{
	uns8 regs[16];
	unsigned char*buf;
	unsigned int lastPos;
	unsigned int updateStep;
	int periodA,periodB,periodC,periodN,periodE;
	int countA,countB,countC,countN,countE;
	unsigned int volA,volB,volC,volE;
	unsigned char envelopeA,envelopeB,envelopeC;
	unsigned char outputA,outputB,outputC,outputN;
	signed char countEnv;
	unsigned char hold,alternate,attack,holding;
	int rng;
	unsigned int volTable[32];
}AY8912;

#define AY_AFINE 0
#define AY_ACOARSE 1
#define AY_BFINE 2
#define AY_BCOARSE 3
#define AY_CFINE 4
#define AY_CCOARSE 5
#define AY_NOISEPER 6
#define AY_ENABLE 7
#define AY_AVOL 8
#define AY_BVOL 9
#define AY_CVOL 10
#define AY_EFINE 11
#define AY_ECOARSE 12
#define AY_ESHAPE 13
#define AY_PORTA 14
#define AY_PORTB 15
#define AY_CLOCK 1773400.0
#define AY_STEP 0x8000

#ifdef DEBUG
#define DEB(x) { if ((CFGGET(debug) & D_AUDIO) != 0) { x } }
#else
#define DEB(x)
#endif

static void ay8912WriteRegister(uns8,uns8);
static void ay8912Update(unsigned int);
static void ay8912SetGain(int);
static AY8912 ay;

void Ay8912Init(void)
{
	AY8912*ayp=&ay;

	ayp->updateStep=(double)AY_STEP*AudioDatas.sampleRate*8.0/AY_CLOCK;
	DEB(Msg(M_DEBUG,"AU: updateStep       %u",ayp->updateStep););

	if(ayp->buf==(unsigned char*)0)
	{
		ay8912SetGain(0x00);
		ayp->periodA=ayp->periodB=ayp->periodC=ayp->updateStep;
		ayp->periodN=ayp->updateStep;
		ayp->periodE=ayp->updateStep>>1;
		ayp->countA=ayp->countB=ayp->countC=ayp->updateStep;
		ayp->countN=1;
		ayp->countE=1;
		ayp->rng=1;
	}
	else
	{
		free(ayp->buf);
	}

	ayp->buf=Malloc((size_t)(3*AudioDatas.samplesPerFrame),"Ay8912Init");

	AudioDatas.ayBuf=ayp->buf;
	ayp->lastPos=0;
}

void Ay8912Reset(void)
{
	AY8912*ayp=&ay;
	int i;

	if(ayp->buf!=(unsigned char*)0)
	{
		for(i=AY_AFINE;	i<=AY_ESHAPE; i++)
		{
			ay8912WriteRegister((uns8)i,0);
		}
	}
}

void Ay8912Out(uns8 reg,uns8 val)
{
	AY8912*ayp=&ay;
	if(reg==AY_ESHAPE||val!=ayp->regs[reg])
	{
		unsigned int pos=TSTATES/AudioDatas.tstatesPerSample;
		if(pos!=ayp->lastPos)
		{
			if(pos>AudioDatas.samplesPerFrame)
			{
				pos=AudioDatas.samplesPerFrame;
			}
			
			ay8912Update(pos);
		}
	
	}
	ay8912WriteRegister(reg,val);
}

static void ay8912WriteRegister(uns8 reg,uns8 val)
{
	AY8912*ayp=&ay;
	int old;

	assert(reg<sizeof(ayp->regs));
	ayp->regs[reg]=val;

	switch(reg)
	{
#define SET_CHANNEL_FREQ(ch)\
		case AY_##ch##COARSE:\
			ayp->regs[AY_##ch##COARSE] &= 0x0f;\
		case AY_##ch##FINE:\
			old = ayp->period##ch;\
			ayp->period##ch = ayp->regs[AY_##ch##FINE] + (ayp->regs[AY_##ch##COARSE] << 8);\
			if (ayp->period##ch == 0)\
			{\
				ayp->period##ch = 1;\
			}\
			ayp->period##ch *= ayp->updateStep;\
			ayp->count##ch += ayp->period##ch - old;\
			if (ayp->count##ch <= 0)\
			{\
				ayp->count##ch = 1;\
			}\
			break;

		SET_CHANNEL_FREQ(A);
		SET_CHANNEL_FREQ(B);
		SET_CHANNEL_FREQ(C);

		case AY_NOISEPER:
			ayp->regs[AY_NOISEPER]&=0x1f;
			old=ayp->periodN;
			ayp->periodN=ayp->regs[AY_NOISEPER];
			if(ayp->periodN==0)
			{
				ayp->periodN=1;
			}
			ayp->periodN*=ayp->updateStep;
			ayp->countN+=ayp->periodN-old;
			if(ayp->countN<=0)
			{
				ayp->countN=1;
			}
			break;

		case AY_ENABLE:
			break;

#define SET_CHANNEL_VOL(ch)\
		case AY_##ch##VOL:\
			ayp->regs[AY_##ch##VOL] &= 0x1f;\
			ayp->envelope##ch = ayp->regs[AY_##ch##VOL] & 0x10;\
			if (ayp->envelope##ch != 0)\
			{\
				ayp->vol##ch = ayp->volE;\
			}\
			else\
			{\
				ayp->vol##ch = ayp->volTable[ayp->regs[AY_##ch##VOL] != 0 ? (ayp->regs[AY_##ch##VOL] << 1) + 1 : 0];\
			}\
			break;

		SET_CHANNEL_VOL(A);
		SET_CHANNEL_VOL(B);
		SET_CHANNEL_VOL(C);

		case AY_EFINE:
		case AY_ECOARSE:
			old=ayp->periodE;
			ayp->periodE=ayp->regs[AY_EFINE]+(ayp->regs[AY_ECOARSE]<<8);
			if(ayp->periodE==0)
			{
				ayp->periodE=ayp->updateStep>>1;
			}
			else
			{
				ayp->periodE*=ayp->updateStep;
			}
			ayp->countE+=ayp->periodE-old;
			if(ayp->countE<=0)
			{
				ayp->countE=1;
			}
			break;

		case AY_ESHAPE:
			ayp->regs[AY_ESHAPE]&=0x0f;
			ayp->attack=(ayp->regs[AY_ESHAPE]&0x04)!=0?0x1f:0x00;
			if((ayp->regs[AY_ESHAPE]&0x08)==0)
			{
				ayp->hold=1;
				ayp->alternate=ayp->attack;
			}
			else
			{
				ayp->hold=ayp->regs[AY_ESHAPE]&0x01;
				ayp->alternate=ayp->regs[AY_ESHAPE]&0x02;
			}
			ayp->countE=ayp->periodE;
			ayp->countEnv=0x1f;
			ayp->holding=0;
			ayp->volE=ayp->volTable[ayp->countEnv^ayp->attack];
			if(ayp->envelopeA!=0){ayp->volA=ayp->volE;}
			if(ayp->envelopeB!=0){ayp->volB=ayp->volE;}
			if(ayp->envelopeC!=0){ayp->volC=ayp->volE;}
			break;

	}
}

void Ay8912FillBuffer(void)
{
	AY8912*ayp=&ay;
	if(ayp->lastPos<AudioDatas.samplesPerFrame)
	{
		ay8912Update(AudioDatas.samplesPerFrame);
	}
	
	ayp->lastPos=0;
}

static void ay8912Update(unsigned int pos)
{
	AY8912*ayp=&ay;
	unsigned char outn;
	unsigned char*bufferA=&ayp->buf[ayp->lastPos];
	unsigned char*bufferB=bufferA+AudioDatas.samplesPerFrame;
	unsigned char*bufferC=bufferB+AudioDatas.samplesPerFrame;
	int length,left,nextevent;
	int volA,volB,volC;

	assert(pos<=AudioDatas.samplesPerFrame);

	length=pos-ayp->lastPos;

#define PROCESS_OUTPUT(ch,mask)\
	if ((ayp->regs[AY_ENABLE] & (mask)) != 0)\
	{\
		if (ayp->count##ch <= length * AY_STEP)\
		{\
			ayp->count##ch += length * AY_STEP;\
		}\
		ayp->output##ch = 1;\
	}\
	else if (ayp->regs[AY_##ch##VOL] == 0)\
	{\
		if (ayp->count##ch <= length * AY_STEP)\
		{\
			ayp->count##ch += length * AY_STEP;\
		}\
	}

	PROCESS_OUTPUT(A,0x01);
	PROCESS_OUTPUT(B,0x02);
	PROCESS_OUTPUT(C,0x04);

	if((ayp->regs[AY_ENABLE]&0x38)==0x38)
	{
		if(ayp->countN<=length*AY_STEP)
		{
			ayp->countN+=length*AY_STEP;
		}
	}
	
	outn=(ayp->outputN|ayp->regs[AY_ENABLE]);

	while (length--!=0)
	{
		volA=volB=volC=0;
		left=AY_STEP;

		do
		{
			nextevent=ayp->countN<left?ayp->countN:left;

#define PROCESS_CHANNEL(ch,mask)\
			if ((outn & (mask)) != 0)\
			{\
				if (ayp->output##ch != 0)\
				{\
					vol##ch += ayp->count##ch;\
				}\
				ayp->count##ch -= nextevent;\
				while (ayp->count##ch <= 0)\
				{\
					ayp->count##ch += ayp->period##ch;\
					if (ayp->count##ch > 0)\
					{\
						ayp->output##ch ^= 1;\
						if (ayp->output##ch != 0)\
						{\
							vol##ch += ayp->period##ch;\
						}\
						break;\
					}\
					ayp->count##ch += ayp->period##ch;\
					vol##ch += ayp->period##ch;\
				}\
				if (ayp->output##ch != 0)\
				{\
					vol##ch -= ayp->count##ch;\
				}\
			}\
			else\
			{\
				ayp->count##ch -= nextevent;\
				while (ayp->count##ch <= 0)\
				{\
					ayp->count##ch += ayp->period##ch;\
					if (ayp->count##ch > 0)\
					{\
						ayp->output##ch ^= 1;\
						break;\
					}\
					ayp->count##ch += ayp->period##ch;\
				}\
			}
			
			PROCESS_CHANNEL(A,0x08);
			PROCESS_CHANNEL(B,0x10);
			PROCESS_CHANNEL(C,0x20);

			ayp->countN-=nextevent;

			if(ayp->countN<=0)
			{
				if(((ayp->rng+1)&2)!=0)
				{
					ayp->outputN=~ayp->outputN;
					outn=ayp->outputN|ayp->regs[AY_ENABLE];
				}
				if((ayp->rng&1)!=0)
				{
					ayp->rng^=0x28000;
				}
				
				ayp->rng>>=1;
				ayp->countN+=ayp->periodN;
			}
			
			left-=nextevent;

		} while(left>0);

		if(ayp->holding==0)
		{
			if((ayp->countE-=AY_STEP)<=0)
			{
				do
				{
					ayp->countEnv--;
					ayp->countE+=ayp->periodE;
				} while(ayp->countE<=0);

				if(ayp->countEnv<0)
				{
					if(ayp->hold!=0)
					{
						if(ayp->alternate!=0)
						{
							ayp->attack^=0x1f;
						}
						ayp->holding=1;
						ayp->countEnv=0;
					}
					else
					{
						if(ayp->alternate!=0&&(ayp->countEnv&0x20)!=0)
						{
							ayp->attack^=0x1f;
						}
						ayp->countEnv&=0x1f;
					}
				}
				
				ayp->volE=ayp->volTable[ayp->countEnv^ayp->attack];
				if(ayp->envelopeA!=0)
				{
					ayp->volA=ayp->volE;
				}
				if(ayp->envelopeB!=0)
				{
					ayp->volB=ayp->volE;
				}
				if(ayp->envelopeC!=0)
				{
					ayp->volC=ayp->volE;
				}
			}
		}
		volA*=ayp->volA;
		volB*=ayp->volB;
		volC*=ayp->volC;
		*bufferA++=(volA/AY_STEP)>>8;
		*bufferB++=(volB/AY_STEP)>>8;
		*bufferC++=(volC/AY_STEP)>>8;
	}
	ayp->lastPos=pos;
}

static void ay8912SetGain(int gain)
{
	AY8912*ayp=&ay;
	int i;
	double out;
	gain&=0xff;
	out=21845.0;
	while(gain-->0)
	{
		out*=1.023292992;
	}
	
	for(i=31;i>0;i--)
	{
		ayp->volTable[i]=out>21845.0?21845U:(unsigned int)out;
		out/=1.188502227;
	}
	ayp->volTable[0]=0;
}
#endif 

