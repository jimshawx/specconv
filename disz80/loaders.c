//-----------------------------------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//-----------------------------------------------------------------------------------------------------------------

//https://faqwiki.zxnet.co.uk/wiki/Loading_routine_%22cores%22

#include <stdlib.h>

#include "loaders.h"
#include "emu.h"
#include "machine.h"
#include "logger.h"

typedef struct
{
	char *name;
	unsigned char detection[20];
	unsigned char hotpatch[20];
	int size;
	unsigned short offset_from_in_a;
	void (*speedup)(void);
	unsigned char flags;
} LOADER;

extern unsigned int tape_cycles;
extern unsigned int cycles_used;
extern MACHINE machine;

/*
ROM Loader

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			RRA
			RET NC
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/
static void rom_loader_fn(void)
{
	REG_PACK *regs = get_regs();

	unsigned int last_cycles_used;

	do
	{
		regs->b.b++;
		tape_cycles += 4; cycles_used += 4;

		if (regs->b.b == 0)
		{
			regs->b.f = FLAGS_ZF;
			regs->pc = peek_fastw(regs->sp);
			regs->sp += 2;
			tape_cycles += 11; cycles_used += 11;
			return;
		}
		tape_cycles += 5; cycles_used += 5;

		regs->b.a = 0x7f;
		tape_cycles += 7; cycles_used += 7;

		regs->b.a = in(0x7ffe); //tape_cycles gets reset to 0
		last_cycles_used = cycles_used;
		tape_cycles += 11; cycles_used += 11;

		unsigned char c = regs->b.a & 1;
		regs->b.a = (regs->b.a >> 1) | (regs->b.f << 7);
		tape_cycles += 4; cycles_used += 4;

		if (!c)
		{
			regs->b.f = 0;
			regs->pc = peek_fastw(regs->sp);
			regs->sp += 2;
			tape_cycles += 11; cycles_used += 11;
			return;
		}
		tape_cycles += 5; cycles_used += 5;

		regs->b.a ^= regs->b.c;
		tape_cycles += 4; cycles_used += 4;

		regs->b.a &= 0x20;
		regs->b.f = 0;
		tape_cycles += 7; cycles_used += 7;

		tape_cycles += 12; cycles_used += 12;
	} while (regs->b.a == 0);
	tape_cycles -= 5; cycles_used -= 5;

	//we're going to add 'cycles_used' to 'tape_cycles' at exit, so we need to adjust
	//to account for the fact we've been incrementing it in expectation of looping again
	tape_cycles -= last_cycles_used;

	regs->b.f = 0;
	regs->pc += 11;
}

static LOADER rom_loader =
{
	"ROM Loader",
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xD0, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	{0xED, 0x00},
	13,
	4,
	rom_loader_fn,
	1
};

/*
Speedlock

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			RRA
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/
static void speedlock_loader_fn(void)
{
	REG_PACK *regs = get_regs();

	unsigned int last_cycles_used;

	do
	{
		regs->b.b++;
		tape_cycles += 4; cycles_used += 4;

		if (regs->b.b == 0)
		{
			regs->b.f = FLAGS_ZF;
			regs->pc = peek_fastw(regs->sp);
			regs->sp += 2;
			tape_cycles += 11; cycles_used += 11;
			return;
		}
		tape_cycles += 5; cycles_used += 5;

		regs->b.a = 0x7f;
		tape_cycles += 7; cycles_used += 7;

		regs->b.a = in(0x7ffe); //tape_cycles gets reset to 0
		last_cycles_used = cycles_used;
		tape_cycles += 11; cycles_used += 11;

		regs->b.a = (regs->b.a >> 1) | (regs->b.f << 7);
		tape_cycles += 4; cycles_used += 4;

		regs->b.a ^= regs->b.c;
		tape_cycles += 4; cycles_used += 4;

		regs->b.a &= 0x20;
		regs->b.f = 0;
		tape_cycles += 7; cycles_used += 7;

		tape_cycles += 12; cycles_used += 12;
	} while (regs->b.a == 0);
	tape_cycles -= 5; cycles_used -= 5;

	//we're going to add 'cycles_used' to 'tape_cycles' at exit, so we need to adjust
	//to account for the fact we've been incrementing it in expectation of looping again
	tape_cycles -= last_cycles_used;

	regs->b.f = 0;
	regs->pc += 10;
}

static LOADER speedlock_loader =
{
	"Speedlock Loader",
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xA9, 0xE6, 0x20, 0x28, 0xF4},
	{0xED, 0x01},
	12,
	4,
	speedlock_loader_fn,
	1
};

/*
Alkatraz

LD-SAMPLE	INC B
			JR NZ,LD-SAMPLE2
			JP <somewhere else>
LD-SAMPLE2	IN A,(FE)
			RRA
			RET Z
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
"Variant" Alkatraz

LD-SAMPLE	INC B
			JR NZ,LD-SAMPLE2
			RET
LD-SAMPLE2	IN A,(FE)
			RRA
			RET Z
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
Bleepload

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			RRA
			NOP
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
Microsphere

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			RRA
			AND A
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
Paul Owens

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			RRA
			RET Z
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
Dinaload

LD-SAMPLE	INC B
			RET Z
			LD A,FF
			IN A,(FE)
			RRA
			RET NC
			XOR C
			AND 20
			JR Z,LD-SAMPLE
*/

/*
Search Loader

LD-SAMPLE	INC B
			RET Z
			LD A,00
			IN A,(FE)
			XOR C
			AND 40
			RET C
			NOP
			JR Z,LD-SAMPLE
*/

/*
"Variant" Search Loader

LD-SAMPLE	INC B
			RET Z
			LD A,7F
			IN A,(FE)
			XOR C
			AND 40
			JR Z,LD-SAMPLE
*/


/*
Digital Integration

LD-SAMPLE	DEC B
			RET Z
			IN A,(FE)
			XOR C
			AND 40
			JP Z,LD-SAMPLE
*/

LOADER *loaders[] =
{
	&rom_loader,
	&speedlock_loader
};

static int machine_memcmp(void *vsrc, unsigned short src1, size_t size)
{
	unsigned char *src0 = vsrc;
	while (size--)
		if (*src0++ != peek_fast(src1++)) return 1;
	return 0;
}

static void machine_memcpy(unsigned short dst, void *vsrc, size_t size)
{
	unsigned char *src = vsrc;
	while (size--)
		poke_fast(dst++, *src++);
}

void detect_loader(unsigned short pc)
{
	LOADER **loader_ptr = loaders;
	for (int i = 0; i < sizeof loaders / sizeof * loaders; i++)
	{
		LOADER *loader = *loader_ptr++;
		if ((loader->flags & 1) && machine_memcmp(loader->detection, pc - loader->offset_from_in_a, loader->size) == 0)
		{
			machine_memcpy(pc - loader->offset_from_in_a, loader->hotpatch, 2);
			elog("[PATCH] patched a loader (%s) at %04X (%d)\n", loader->name, pc - loader->offset_from_in_a, pc - loader->offset_from_in_a);
			break;
		}
	}
}

void run_hotpatch(unsigned char i)
{
	loaders[i]->speedup();
}
