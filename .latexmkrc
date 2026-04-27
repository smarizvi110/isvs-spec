# latexmk configuration for VS Code LaTeX Workshop
# Project uses XeLaTeX + biber.
use Cwd qw(abs_path);
use File::Basename qw(dirname basename);

my $start_dir = abs_path('.');
my $project_dir;

if (defined $start_dir && -d "$start_dir/src" && -f "$start_dir/src/main.tex") {
	$project_dir = $start_dir;
} elsif (defined $start_dir && basename($start_dir) eq 'src' && -f "$start_dir/main.tex") {
	$project_dir = dirname($start_dir);
} else {
	$project_dir = $start_dir;
}

my $build_dir = "$project_dir/.build";
my $final_pdf = "$project_dir/ISVS_Specification.pdf";
my $src_dir = "$project_dir/src";

# Ensure bibliography files are discoverable regardless of invocation cwd.
my $bibinputs = "$src_dir:$project_dir:";
$bibinputs .= $ENV{'BIBINPUTS'} if defined $ENV{'BIBINPUTS'};
$ENV{'BIBINPUTS'} = $bibinputs;

# If latexmk is launched from src/, normalize execution to project root.
# Rewrite plain tex filenames so both `main.tex` and `src/main.tex` work.
if (defined $start_dir && $start_dir eq $src_dir) {
	for (@ARGV) {
		next if /^-/;
		if (/\.tex$/ && $_ !~ m{/}) {
			$_ = "src/$_";
		}
	}
	chdir $project_dir or die "Cannot chdir to project root: $project_dir\n";
}

$pdf_mode = 1;
$jobname = 'ISVS_Specification';
$out_dir = $build_dir;
$aux_dir = $build_dir;

# Use XeLaTeX for all PDF builds.
$pdflatex = 'xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';

# Use biber for bibliography processing (biblatex backend).
$bibtex = 'biber %O %B';

# Trigger bibliography rebuild when the bcf changes.
$bibtex_use = 2;

# Extra files to clean with latexmk -c / -C.
$clean_ext = 'run.xml bcf bbl blg synctex.gz';

# Keep only one final PDF at repository root.
$success_cmd = "if [ -f '$build_dir/ISVS_Specification.pdf' ]; then mv -f '$build_dir/ISVS_Specification.pdf' '$final_pdf'; fi; rm -f '$project_dir/src/ISVS_Specification.pdf'; rm -rf '$project_dir/src/.build'";
