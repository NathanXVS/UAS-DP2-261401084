uses crt;
var
    n: string;
    j: integer;
    t, s: longint;
    d: longint;
function hitungdiskon(total: longint): longint;
begin
    if total >= 200000 then
        hitungdiskon := total * 0.1
    else
        hitungdiskon := total * 0;
end;
procedure cetakstruk(namabarang: string; total: longint; diskon: longint);
begin
    clrscr;
    writeln('Nama barang: ', namabarang);
    writeln('Total: ', total);
    writeln('Diskon: ', diskon);
end;
begin
    clrscr;
    write('Nama barang: ');
    readln(n);
    write('Harga');
    readln(t);
    write('Jumlah: ');
    readln(j);
    s := t * j;
    writeln('Diskon: ', hitungdiskon(s));
    d := hitungdiskon(s);
    cetakstruk(n, s, d);
end.