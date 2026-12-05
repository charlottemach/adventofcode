use v6;

my %order = 'r' => 1, 'o' => 2, 'y' => 3, 'g' => 4, 'b' => 5, 'v' => 6;
my @preference = ('r','v','b','g','y','o');

sub distance(@instr) {
    my $dist = 0;
    my $ptr = 'r';
    for @instr -> $i {
        my $next = %order{$i};
        my $cur = %order{$ptr};
        if ($next <= $cur) {
            $dist += 6;
        }
        $dist += $next - $cur;
        $ptr = $i;
    }
    return $dist;
}

sub rearrangedDistance(%count) {
    my $dist = 0;
    my $cur = 'r';
    for @preference -> $p {
        if ($cur eq $p) {
            $dist += %count{$p} * 6;
        } else {
            my $next = %order{$p};
            my $c = %order{$cur};
            if ($next <= $c) {
                $dist += 6;
            }
            $dist += (%count{$p}-1) * 6;
            $dist += $next - $c;
        }
        $cur = $p;
    }
    return $dist;
}


sub MAIN() {
    my @instr= "input.txt".IO.slurp.trim.split("",:skip-empty);

    my $dist = distance(@instr);
    say 'A: ', $dist;

    my %count = 'r' => 0, 'o' => 0, 'y' => 0, 'g' => 0, 'b' => 0, 'v' => 0;
    for @instr -> $i {
        my $tmp = %count{$i};
        %count{$i} = $tmp + 1;
    }

    $dist = rearrangedDistance(%count);
    say 'B: ', $dist;
}
