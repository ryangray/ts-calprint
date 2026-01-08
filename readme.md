# Calendar Print

Version 2.0

This prints a calendar with images before each month and prints the month and 
year above each calendar month in a large font.

Version 2 is a reconstruction of a program that I had back in the day. It used
the CALENDAR program by Chuck Dawson of the Fort Worth user group and added the
ability to go throught the months of a year, loading saved SCREEN# files to use
as artwork to print above each month's calendar. Back then, I only had the 2040
printer, so they were always small calendars, which were pretty easy to mail in
an envelope. When I recovered the CALENDAR program off an old Fort Worth user
group library tape, I decided to re-make the program since I couldn't seem to
find it in my old tapes, but I did recover the fonts I had used along with a few
of the old SCREEN$ files.

If using real hardware, you will need a ZX Printer or TS2040 or AlphaCom 32 
printer or equivalent attached as this uses the standard ZX Printer commands
LPRINT and COPY. If using an emulator, it needs to emulate the standard printer.


## The Files

The calprint.tap contents are:

- Program: calprint
- Bytes: 2xTop (big font upper half)
- Bytes: 2xBottom (big font lower half)

The program auto starts and loads the fonts.

A distribution calprint_pix.tap includes some the old SCREEN$ files I made to 
use for month images, but there are only a few I had recovered.

# Preparing with the Emulator

If using the Fuse emulator, you need to find where it stores the printout.txt
and printout.pbm files. This should be your home folder on Linux and Mac, and 
your %USERPROFILE% folder on Windows (usually C:\Users\yourusername). You then 
delete the printout.pbm file, which is a portable bitmap image that stores an 
image of things sent to the emulated ZX Printer. Deleting it will cause a new 
one to be started, but you have to do this before starting Fuse, or it won't 
make a new one if you delete it while Fuse is running.

I've not figured out what to do yet for the Zesarux emulator.

## Using the Program

Now run Fuse and run the program. You will be prompted to choose to load 
screens, make a random graphic, have no pictures, or ask for each month. If you
choose pictures, you need to get the tape or tap files ready, but you will have 
a final prompt each time. I couldn't get all my pic files recovered or even find 
all the files, so I've only included a few as separate tap files since you can 
choose other things to do for the other months. These are the tap files with 
names ending with "_screen".

The random option at least lets you have something without having to find or 
make pictures. It uses the commands: 
	PLOT 0,127: DRAW OVER 1; 0,175,g*PI
where `g` is a random odd integer that should give something ineresting and
hopefully reliably not give a plot error. Perhaps you could change it to 
something else, you could use the value of the variable `m` which is the current
month number.

When loading images, once a beep is heard, you should stop the tape if using 
real hardware. There will be a pause while it uses the COPY command to print the
screen to the printer. The emuator will be adding to the printout.pbm file. Then
the screen will then clear and print the calendar for a month, which is also 
sent to the printer. After that, you will be prompted to prepare the tape for 
the next month's image to load.

# Printing with the Emulator

For the Fuse emuator, you get one tall image file in ~/printout.pbm. This is 
tricky to manually manipulate into a paginated calendar, but here the handy 
but opaque tool `imagemagick` is our friend. 

You install this with:

    sudo apt-get install imagemagick
    
You will have to apply the PDF security fix of removing lines from the 
`/etc/ImageMagick-6/policy.xml` [according to this solution](https://stackoverflow.com/a/59193253)
since at least on Raspberry Pi, I get version 6, which blocks PDF creation, but 
since my Ghostscript version is 9.24 or later, you can remove the restriction.

Finally, issue the magic command:

    convert ~/printout.pbm -crop 256x368 +repage -resize 150x150% -page letter -gravity center cal2023.pdf
    
This tells it to crop printout.pbm into 256 pixel wide by 368 pixel high 
sections, making a new page after each, resizing them by 1.5x and centering 
each on the page, and finally combining all the pages into one PDF.

You can make them about actual size and 4 to a page with:

	montage ~/printout.pbm -crop 256x368 -mode Concatenate -bordercolor white -border 16x14 -tile 2x2 -gravity center cal2023-4up.pdf
	
I have included `makepdf` and `makepdf4up` scripts with these commands to do
this.
