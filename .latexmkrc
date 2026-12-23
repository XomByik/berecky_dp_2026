add_cus_dep( 'acn', 'acr', 0, 'makeglossaries' );
add_cus_dep( 'glo', 'gls', 0, 'makeglossaries' );
$clean_ext .= " acr acn alg bbl glo gls glg run.xml bcf";

sub makeglossaries {
    my ($base_name, $path) = fileparse( $_[0] );
    pushd $path;
    my $return = system "makeglossaries", $base_name;
    popd;
    return $return;
}

if (! -d 'build') {
    mkdir 'build' or die "Cannot create build directory: $!";
}
if (! -d 'build/chapters') {
    mkdir 'build/chapters' or die "Cannot create build/chapters directory: $!";
}
if (! -d 'build/appendixes') {
    mkdir 'build/appendixes' or die "Cannot create build/appendixes directory: $!";
}

$out_dir  = '.';
$aux_dir  = 'build';
$pdf_mode = 4;
$lualatex = 'lualatex -synctex=1 -shell-escape -interaction=nonstopmode -file-line-error %O %S';
