{ pkgs, ... }:
let
	new_cursor = name:
		pkgs.stdenv.mkDerivation {
			pname	= name;
			version = "1";
			src		= ../cursors/${name};

			dontBuild = true;
			dontConfigure = true;

			installPhase = ''
				local themeName="${name}"
				local themeDir="$out/share/icons/${name}"
				
				# 1. Create the destination directory and copy files
				mkdir -p $themeDir
				cp -r $src/* $themeDir/
				
				# 2. Create the required index.theme file
				cat << EOF > $themeDir/index.theme
[Icon Theme]
Name=Posy's Cursor Theme
Comment=Custom theme based on Posy's Windows cursors
Inherits=Adwaita # Fallback to a known good theme if a cursor is missing
EOF

				# 3. Create the necessary Xcursor symbolic links
				# These links map standard Linux cursor names (e.g., left_ptr) to your .cur files.
				# The links must be in the root of the theme folder ($themeDir).

				# Primary Pointer
				ln -s "Posy cursor.cur" $themeDir/left_ptr
				ln -s "Posy cursor.cur" $themeDir/X_cursor
				
				# Text I-Beam
				ln -s "Posy beam.cur" $themeDir/text
				
				# Link/Hand
				ln -s "Posy hand.cur" $themeDir/hand2
				
				# Busy/Waiting Cursors
				ln -s "Posy wait max 96.ani" $themeDir/wait # Used when an application is busy
				ln -s "Posy background max 96.ani" $themeDir/progress # Used when the system is busy in the background
				
				# Move/Resize Cursors
				ln -s "Posy move.cur" $themeDir/move
				ln -s "Posy size EW.cur" $themeDir/ew-resize # Horizontal resize
				ln -s "Posy size NS.cur" $themeDir/ns-resize # Vertical resize
				ln -s "Posy size NwSe.cur" $themeDir/nwse-resize # Diagonal resize 1
				ln -s "Posy size NeSw.cur" $themeDir/nesw-resize # Diagonal resize 2
				
				# Forbidden/No-drop cursor
				ln -s "Posy forbidden.cur" $themeDir/not-allowed
			'';
		};

	posys_cursor = new_cursor "posys_cursor";
in
{
	services.unclutter = {
		enable		 = true;
		threshold	 = 10;
		timeout		 = 1;
		extraOptions = [
			"reset"
			# "noevent"
		];
	};

    # System Cursor
	environment.systemPackages = [ posys_cursor ];
	environment.sessionVariables = {
		XCURSOR_THEME = "posys_cursor";
		XCURSOR_SIZE  = "30";
	};
}

