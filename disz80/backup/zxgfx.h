//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
void create_screen(void);
void kill_screen(void);
void convert_scanline(unsigned int first_line, unsigned int line, unsigned char *screen, unsigned char flash, unsigned char border);
void convert_screen(unsigned int first_line, unsigned int lines, unsigned char *screen, unsigned char flash, unsigned char *borders);
void dirty_screen(unsigned int first_line, unsigned short address);
void repaint_screen(unsigned int first_line);
void dirty_whole_screen(void);
void set_screen_size(unsigned int width, unsigned int height);
void get_screen_size(unsigned int *width, unsigned int *height);

#define GFX_SCREEN 1
#define GFX_SPRITE 2
#define GFX_CHAR   4
#define GFX_ATTR   8

