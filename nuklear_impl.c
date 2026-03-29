#define NK_IMPLEMENTATION
#define NK_INCLUDE_FIXED_TYPES
#define NK_INCLUDE_STANDARD_IO
#define NK_INCLUDE_STANDARD_VARARGS
#define NK_INCLUDE_DEFAULT_ALLOCATOR
#define NK_INCLUDE_DEFAULT_FONT
#define NK_INCLUDE_VERTEX_BUFFER_OUTPUT
#define NK_INCLUDE_FONT_BAKING
#include <stdlib.h>
#define NK_SIZE_TYPE unsigned long long
#define NK_POINTER_TYPE unsigned long long
#include "nuklear.h"
#define NK_SIZE_TYPE unsigned long long
#define NK_POINTER_TYPE unsigned long long

static float chemical_nk_default_font_width(nk_handle handle, float height, const char *text, int len) {
    NK_UNUSED(handle);
    NK_UNUSED(text);
    if (len <= 0) return 0.0f;
    return ((float)len) * (height * 0.5f);
}

static struct nk_user_font chemical_nk_default_font = {
    {0},
    12.0f,
    chemical_nk_default_font_width,
#ifdef NK_INCLUDE_VERTEX_BUFFER_OUTPUT
    0,
    {0}
#endif
};

struct nk_context* nk_allocate_context(void) {
    return (struct nk_context*)calloc(1, sizeof(struct nk_context));
}

void nk_free_context(struct nk_context *ctx) {
    if (!ctx) return;
    nk_free(ctx);
    free(ctx);
}

nk_bool nk_init_with_default_font(struct nk_context *ctx) {
    nk_bool ok = nk_init_default(ctx, &chemical_nk_default_font);
    if (ok) {
        nk_style_set_font(ctx, &chemical_nk_default_font);
    }
    return ok;
}

struct nk_user_font* nk_get_default_font(void) {
    return &chemical_nk_default_font;
}
