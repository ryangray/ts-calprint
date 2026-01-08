# Bundle with the fonts
calprint.tap: calprint_prog.tap 2x_fonts.tap
	cat $^ > $@

# Just the program
calprint_prog.tap: calprint.bas
	zmakebas -n calprint -a 9500 -o $@ $<

# Bundle with the old SCREEN$ pix
calprint_pix.tap: calprint.tap
	cat $< 2010_screen.tap boat_screen.tap man_screen.tap triangles_screen.tap volcano_screen.tap > $@
