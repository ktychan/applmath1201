my ($root) = grep { -e "$_/guidednotes/latexmkrc" } ('.', '..');
my $rc = Cwd::abs_path($root // '.') . '/guidednotes/latexmkrc';
do $rc or die "Latexmk: cannot load $rc: " . ($@ || $!) . "\n";
