# Library Manager

A library manager split into the *core*, which contains all the core logic of the library, and the *app*, which contains all the user interaction classes. The required dependency provided for the class, *po-uilib*, is **not** included. The code will not run without it.

The only available implementation is in portuguese.

This was a project made for the PO (Programação com Objetos / Object Oriented Programming) class at IST alongside Leonardo Guerreiro.

## How to use

Simply enter the number that refers to the functionality you wish to invoke.

## Run

To run the program, with or without an import file:

```bash
make
java -cp bci-app/bci-app.jar:po-uilib/po-uilib.jar:bci-core/bci-core.jar bci.app.App
java -cp bci-app/bci-app.jar:po-uilib/po-uilib.jar:bci-core/bci-core.jar -Dimport=file_name.import bci.app.App
```

To run the tests:
```bash
unzip public_tests.zip
chmod +x run_tests.sh
./run_tests.sh
```