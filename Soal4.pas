uses crt;
type
    tbarang = record
        kode, namabarang: string;
        harga, subtotal: longint;
        jumlah: integer;
    end;
var
    barang: array[1..30] of tbarang;
    n, i: integer;
    total: longint;
begin
    clrscr;
    total := 0;
    write('Input jumlah barang yang dibeli: ');
    readln(n);
    for i := 1 to n do
    begin
        writeln('Data barang ke-', i);
        with barang[i] do
        begin
            write('Nama barang: ');
            readln(namabarang);
            write('Kode: ');
            readln(kode);
            write('Harga: ');
            readln(harga);
            write('Jumlah: ');
            readln(jumlah);
            subtotal := harga * jumlah;
            writeln('Subtotal: ', subtotal);
            total := total + subtotal;
            writeln('-----------------------------');
        end;
    end;
    clrscr;
    writeln('Data keseluruhan barang belanjaan');
    for i := 1 to n do
    begin
        with barang[i] do
        begin
            writeln('Data barang ke-', i);
            writeln('Nama barang: ', namabarang);
            writeln('Kode: ', kode);
            writeln('Harga: ', harga);
            writeln('Jumlah: ', jumlah);
            writeln('Subtotal: ', subtotal);    
        end;
        writeln('--------------------------');
    end;
    writeln('Total harga: ', total);
end.