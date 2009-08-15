//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void AY_reg0(unsigned char);
static void AY_reg1(unsigned char);
static void AY_reg2(unsigned char);
static void AY_reg3(unsigned char);
static void AY_reg4(unsigned char);
static void AY_reg5(unsigned char);
static void AY_reg6(unsigned char);
static void AY_reg7(unsigned char);
static void AY_reg8(unsigned char);
static void AY_reg9(unsigned char);
static void AY_regA(unsigned char);
static void AY_regB(unsigned char);
static void AY_regC(unsigned char);
static void AY_regD(unsigned char);
static void AY_regE(unsigned char);
static void AY_regF(unsigned char);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned char curr_reg;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

void AY_reg(unsigned char reg)
{
	curr_reg = reg;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static const void (*AY_data_fn[16])(unsigned char)=
{
	AY_reg0,
	AY_reg1,
	AY_reg2,
	AY_reg3,
	AY_reg4,
	AY_reg5,
	AY_reg6,
	AY_reg7,
	AY_reg8,
	AY_reg9,
	AY_regA,
	AY_regB,
	AY_regC,
	AY_regD,
	AY_regE,
	AY_regF,
};

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void AY_data(unsigned char data)
{
	AY_data_fn[curr_reg](data);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

//A fine
static void AY_reg0(unsigned char data)
{
}

//A coarse
static void AY_reg1(unsigned char data)
{
}

//B fine
static void AY_reg2(unsigned char data)
{
}

//B coarse
static void AY_reg3(unsigned char data)
{
}

//C fine
static void AY_reg4(unsigned char data)
{
}

//C coarse
static void AY_reg5(unsigned char data)
{
}

//noise period
static void AY_reg6(unsigned char data)
{
}

//enable
static void AY_reg7(unsigned char data)
{
}

//A vol
static void AY_reg8(unsigned char data)
{
}

//B vol
static void AY_reg9(unsigned char data)
{
}

//C vol
static void AY_regA(unsigned char data)
{
}

//E fine
static void AY_regB(unsigned char data)
{
}

//E coarse
static void AY_regC(unsigned char data)
{
}

//E shape
static void AY_regD(unsigned char data)
{
}

//port A
static void AY_regE(unsigned char data)
{
}

//port B
static void AY_regF(unsigned char data)
{
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void AY_update(int cycles)
{
}
