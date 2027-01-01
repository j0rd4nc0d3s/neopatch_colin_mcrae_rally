bits 32
org 0x461808
; Reuse the identical source/destination pair of the last sprite.
; The previous records now hold 13 texture handles.
    push dword 0x4f2838
.next:
    sub dword [esi+0x57afb4],20
    mov eax,[esi+0x57afb4]
    cmp eax,-50
    jle .skip
    cmp eax,50
    jge .skip
    mov ecx,[esp]
    mov ecx,[ecx]
    test ecx,ecx
    jz .skip
    neg eax
    lea edx,[esp+0x28]
    push edi
    push edx
    push dword [esp+0x58]
    push ebp
    push dword [esp+0x58]
    push eax
    push byte 2
    push ecx
    push ebx
    push dword 0x4f2878
    call 0x461b50
    push eax
    push dword 0x4f2870
    call 0x49b420
.skip:
    add dword [esp],4
    cmp dword [esp],0x4f286c
    jb .next
    ; Undo the ten extra steps so the caller sees the original final offset.
    add dword [esi+0x57afb4],200
    pop ecx
    jmp 0x461928
