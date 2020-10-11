//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#pragma once
char *update_basic(void);
double decodeFP(unsigned char *q);
char *get_sysvars(void);
char *tokenise(char *txt);
char *basic_sample(void);
const char *get_keyword_txt(int k);

void gen_sysvar_if1_labels(void);
void gen_sysvar_labels_48k(void);
