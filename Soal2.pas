uses crt;
const
    max = 30;
var
    j: array[1..max] of longint;
    i, n: integer;
    t, maks: longint;
    r: real;
begin
    clrscr;
    t := 0;
    maks := 0;
    write('Berapa hari? ');
    readln(n);
    for i := 1 to n do
    begin
        writeln('Hari ke-', i);
        write('Omzet: ');
        readln(j[i]);
        writeln;
        t := t + j[i];
        if (i = 1) or (j[i] > maks) then
            maks := j[i];
    end;
    r := t / n;
    writeln('Total omzet selama ', i, ' hari: ', t);
    writeln('Rata-rata omzet harian: ', r:0:2);
    writeln('Nilai omzet yang diraih: ', maks);
end.