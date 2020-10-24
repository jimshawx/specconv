//-----------------------------------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//-----------------------------------------------------------------------------------------------------------------

//https://faqwiki.zxnet.co.uk/wiki/Loading_routine_%22cores%22

#include <stdlib.h>

#include "loaders.h"
#include "emu.h"
#include "machine.h"
#include "logger.h"

typedef enum
{
	ACTIVE=1
} LOADERFLAGS;

typedef struct
{
	char *name;
	unsigned char hotpatch_number;
	unsigned char detection[20];
	int size;
	unsigned short offset_from_in_a;
	void (*speedup)(void);
	LOADERFLAGS flags;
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
	"ROM Loader", 0,
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xD0, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	13, 4,
	rom_loader_fn,
	ACTIVE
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
	"Speedlock Loader", 1,
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xA9, 0xE6, 0x20, 0x28, 0xF4},
	12, 4,
	speedlock_loader_fn,
	ACTIVE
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
static void bleepload_loader_fn(void)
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
	regs->pc += 11;
}

static LOADER bleepload_loader =
{
	"Bleepload Loader", 2,
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0x00, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	13, 4,
	bleepload_loader_fn,
	ACTIVE
};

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
static void microsphere_loader_fn(void)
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
	regs->pc += 11;
}

static LOADER microsphere_loader =
{
	"Microsphere Loader", 3,
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xA7, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	13, 4,
	microsphere_loader_fn,
	ACTIVE
};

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
static void paulowens_loader_fn(void)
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

		if (regs->b.b == 0)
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

static LOADER paulowens_loader =
{
	"Paul Owens Loader", 4,
	{0x04, 0xC8, 0x3E, 0x7F, 0xDB, 0xFE, 0x1F, 0xC8, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	13, 4,
	paulowens_loader_fn,
	ACTIVE
};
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
static void dinaload_loader_fn(void)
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

		regs->b.a = 0xff;
		tape_cycles += 7; cycles_used += 7;

		regs->b.a = in(0xfffe); //tape_cycles gets reset to 0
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

static LOADER dinaload_loader =
{
	"Dinaload Loader", 5,
	{0x04, 0xC8, 0x3E, 0xFF, 0xDB, 0xFE, 0x1F, 0xD0, 0xA9, 0xE6, 0x20, 0x28, 0xF3},
	13, 4,
	dinaload_loader_fn,
	ACTIVE
};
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
static void search_loader_fn(void)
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

		regs->b.a = 0;
		tape_cycles += 7; cycles_used += 7;

		regs->b.a = in(0x00fe); //tape_cycles gets reset to 0
		last_cycles_used = cycles_used;
		tape_cycles += 11; cycles_used += 11;

		regs->b.a ^= regs->b.c;
		tape_cycles += 4; cycles_used += 4;

		regs->b.a &= 0x40;
		regs->b.f = 0;
		tape_cycles += 7; cycles_used += 7;

		tape_cycles += 5; cycles_used += 5;

		tape_cycles += 4; cycles_used += 4;

		tape_cycles += 12; cycles_used += 12;
	} while (regs->b.a == 0);
	tape_cycles -= 5; cycles_used -= 5;

	//we're going to add 'cycles_used' to 'tape_cycles' at exit, so we need to adjust
	//to account for the fact we've been incrementing it in expectation of looping again
	tape_cycles -= last_cycles_used;

	regs->b.f = 0;
	regs->pc += 11;
}

static LOADER search_loader =
{
	"Search Loader", 6,
	{0x04, 0xC8, 0x3E, 0x00, 0xDB, 0xFE, 0xA9, 0xE6, 0x40, 0xD8, 0x00, 0x28, 0xF3},
	13, 4,
	search_loader_fn,
	ACTIVE
};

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
static void search_variant_loader_fn(void)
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

		regs->b.a ^= regs->b.c;
		tape_cycles += 4; cycles_used += 4;

		regs->b.a &= 0x40;
		regs->b.f = 0;
		tape_cycles += 7; cycles_used += 7;

		tape_cycles += 12; cycles_used += 12;
	} while (regs->b.a == 0);
	tape_cycles -= 5; cycles_used -= 5;

	//we're going to add 'cycles_used' to 'tape_cycles' at exit, so we need to adjust
	//to account for the fact we've been incrementing it in expectation of looping again
	tape_cycles -= last_cycles_used;

	regs->b.f = 0;
	regs->pc += 9;
}

static LOADER search_variant_loader =
{
	"Variant Search Loader", 7,
	{0x04, 0xC8, 0x3E, 0x7f, 0xDB, 0xFE, 0xA9, 0xE6, 0x40, 0x28, 0xF5},
	11, 4,
	search_variant_loader_fn,
	ACTIVE
};

/*
Digital Integration

LD-SAMPLE	DEC B
			RET Z
			IN A,(FE)
			XOR C
			AND 40
			JP Z,LD-SAMPLE
*/
static void digital_integration_loader_fn(void)
{
	REG_PACK *regs = get_regs();

	unsigned int last_cycles_used;

	do
	{
		regs->b.b--;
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

		regs->b.a = in(0x7ffe); //tape_cycles gets reset to 0
		last_cycles_used = cycles_used;
		tape_cycles += 11; cycles_used += 11;

		regs->b.a ^= regs->b.c;
		tape_cycles += 4; cycles_used += 4;

		regs->b.a &= 0x40;
		regs->b.f = 0;
		tape_cycles += 7; cycles_used += 7;

		tape_cycles += 12; cycles_used += 12;
	} while (regs->b.a == 0);
	tape_cycles -= 5; cycles_used -= 5;

	//we're going to add 'cycles_used' to 'tape_cycles' at exit, so we need to adjust
	//to account for the fact we've been incrementing it in expectation of looping again
	tape_cycles -= last_cycles_used;

	regs->b.f = 0;
	regs->pc += 7;
}

static LOADER digital_integration_loader =
{
	"Digitial Integration Loader", 8,
	{0x05, 0xC8, 0xDB, 0xFE, 0xA9, 0xE6, 0x40, 0x28, 0xF7},
	9, 2,
	digital_integration_loader_fn,
	ACTIVE
};

LOADER *loaders[] =
{
	&rom_loader,
	&speedlock_loader,
	&bleepload_loader,
	&microsphere_loader,
	&paulowens_loader,
	&dinaload_loader,
	&search_loader,
	&search_variant_loader,
	&digital_integration_loader,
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

int n_failed_patches = 0;
unsigned short failed_patches[100];

void detect_loader(unsigned short pc)
{
	for (int i = 0; i < n_failed_patches; i++)
		if (failed_patches[i] == pc)
			return;

	LOADER **loader_ptr = loaders;
	for (int i = 0; i < sizeof loaders / sizeof * loaders; i++)
	{
		LOADER *loader = *loader_ptr++;
		unsigned short loader_address = pc - loader->offset_from_in_a;
		if ((loader->flags & ACTIVE) && machine_memcmp(loader->detection, loader_address, loader->size) == 0)
		{
			poke_fast(loader_address, 0xED);
			poke_fast(loader_address + 1, loader->hotpatch_number);
			elog("[PATCH] patched a loader (%s) at %04X (%d) - hotpatch # %u\n", loader->name, loader_address, loader_address, loader->hotpatch_number);
			break;
		}
	}
	failed_patches[n_failed_patches++] = pc;

	elog("[PATCH] failed to patch a loader at %04X (%d)\n", pc, pc);
	for (unsigned short i = pc - 4; i < pc - 4 + 13; i++)
		elog("%02X ", peek_fast(i));
	elog("\n");
}

void run_hotpatch(unsigned char i)
{
	loaders[i]->speedup();
}
