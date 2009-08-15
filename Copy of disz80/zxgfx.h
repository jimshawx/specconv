void gfx_auto(int offset, int w, int h, unsigned int flags, char *name);
int gfx_dialog(int offset, int w, int h);
void convert_screen(unsigned char *borders, unsigned char *screen, unsigned int *rgb, int flash);
void create_screen(void);
void kill_screen(void);
void set_screen_scale(float ss, int border_x, int border_y);
void get_emu_screen_size(int *x, int *y);

#define GFX_SCREEN 1
#define GFX_SPRITE 2
#define GFX_CHAR   4
#define GFX_ATTR   8

