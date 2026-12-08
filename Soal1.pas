uses crt;
var
    i, j, n: integer;
begin
    clrscr;
    write('Input jumlah sisi: ');
    readln(n);
    i := 1;
    j := 1;
    repeat
        i := i + 1;
        write('*');
        j := j + 1;
        write('*');
        writeln;
    until (i = n + 1) and (j = n + 1);
end.