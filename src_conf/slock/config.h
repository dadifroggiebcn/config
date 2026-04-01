/* user and group to drop privileges to */
static const char *user  = "nobody";
static const char *group = "nogroup";

/*Font settings for the time text*/
static const float textsize=70.0;
static const char* textfamily="0xProto Nerd Font Mono";
static const double textcolorred=255;
static const double textcolorgreen=255;
static const double textcolorblue=255;


static const char *colorname[NUMCOLS] = {
        [INIT] =   "#2a2925",   /* after initialization - deep shadow */
        [INPUT] =  "#3d5c5a",   /* during input         - mountain haze */
        [FAILED] = "#c0392b",   /* wrong password       - wildflower red */
};

/* treat a cleared input like a wrong password (color) */
static const int failonclear = 1;
