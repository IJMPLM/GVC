#include <graphics.h>
#include <iostream>

int main(int argc, char *argv[])
{
    int gd = DETECT, gm = 0;
    initgraph(&gd, &gm, "");
    line(10,10, 60, 50);
    getch();
    closegraph();
    return 0;
}
