; test.asm - file to test random assembly stuff

INCLUDELIB kernel32.lib
ExitProcess PROTO uExitCode:DWORD

        .CODE
start   PROC
        sub     rsp, 40

        xor     eax, eax    ; eax = 0   (00000000h)
        not     eax         ; eax = -1 (0FFFFFFFFh)
        and     eax, 15     ; eax = 15  (0000000Fh)

        xor     ecx, ecx
        call    ExitProcess
start   ENDP
        END
