bits 32
org 0x4607a9
; Classic HUD. Replace the unrolled label loader; leave needle and gear alone.
    push esi
    push edi
    push ebp
    sub esp,4096
    mov byte [esp],0
    sub esp,2304
    mov ebp,esp
    mov edi,esp
    xor eax,eax
    mov ecx,1600
    rep stosd
    inc dword [ebp+6368]
    mov esi,1
    mov edi,0x4f268c
.next:
    cmp esi,22
    jae .extra
    mov edx,[0x57c578]
    push byte 2
    push dword [edx+4*esi]
    call 0x495ed0
    cmp esi,12
    jb .upload
    ; High and Low share the files for 150 through 200. For earlier
    ; marks use Low as a consistent donor without changing the High upload.
    cmp esi,16
    jae .capture
    cmp dword [0x57c578],0x4f258c
    jne .upload
.capture:
    call capture
    jmp .upload
.extra:
    call make_label
.upload:
    test eax,eax
    jz .store
    push byte 1
    push eax
    call 0x499ec0
    mov [edi],eax
    push eax
    call 0x421c90
    jmp .advance
.store:
    mov [edi],eax
.advance:
    cmp esi,12
    jb .advance_handle
    cmp esi,16
    jae .advance_handle
    cmp dword [0x57c578],0x4f258c
    je .advance_handle
    push byte 2
    push dword [0x4f258c+4*esi]
    call 0x495ed0
    call capture
.advance_handle:
    add edi,24
    inc esi
    cmp esi,19
    jb .next
    lea edi,[esi*4+0x4f2838-19*4]
    cmp esi,31
    jbe .next
    add esp,6400
    pop ebp
    pop edi
    pop esi
    jmp 0x460bed

; Cache the middle digit from each of the game's 110,...,190 and the entire 200 BMPs
; before the texture uploader reuses its temporary input buffer.
; EBP: shared RGB palette, 9 strips of 11x32 pixels, 200 template, decoded BMP,
; then palette size and a bit mask of successfully captured strips.
%define strips 1024
%define base200 4192
%define pixels 5216
%define count 6368
%define valid 6372
capture:
    pushad
    test eax,eax
    jz .done
    cmp word [eax],0x4d42
    jne .done
    cmp dword [eax+18],32
    jne .done
    cmp dword [eax+22],32
    jne .done
    cmp dword [eax+30],0
    jne .done
    movzx ecx,word [eax+28]
    cmp ecx,4
    je .format
    cmp ecx,8
    jne .done
.format:
    mov edx,[eax+10]
    cmp edx,1078
    ja .done
    cmp edx,54
    jb .done
    lea esi,[eax+edx]
    lea ebx,[eax+54]
    xor ecx,ecx
.decode:
    mov eax,ecx
    cmp byte [ebx-26],8
    je .byte
    shr eax,1
    movzx eax,byte [esi+eax]
    test cl,1
    jnz .low
    shr eax,4
.low:
    and eax,15
    jmp .rgb
.byte:
    movzx eax,byte [esi+eax]
.rgb:
    lea edi,[ebx+eax*4+4]
    cmp edi,esi
    ja .done
    mov eax,[edi-4]
    and eax,0xffffff
    push ecx
    mov edi,ebp
    mov ecx,[ebp+count]
    repne scasd
    je .found
    cmp dword [ebp+count],256
    jae .overflow
    stosd
    inc dword [ebp+count]
.found:
    pop ecx
    sub edi,ebp
    shr edi,2
    dec edi
    mov eax,edi
    mov [ebp+pixels+ecx],al
    inc ecx
    cmp ecx,1024
    jb .decode
    jmp .split
.overflow:
    pop ecx
    jmp .done
.split:
    mov eax,[esp+4]
    sub eax,12
    bts [ebp+valid],eax
    lea esi,[ebp+pixels]
    ; 120, 130 and 140 sit a pixel higher than the 200 template.
    ; The decoded buffer has a trailing zero row for this adjustment.
    cmp eax,1
    jb .aligned
    cmp eax,3
    ja .aligned
    add esi,32
.aligned:
    cmp eax,9
    jne .middle
    lea edi,[ebp+base200]
    mov ecx,256
    rep movsd
    jmp .done
.middle:
    imul edi,eax,352
    lea edi,[ebp+strips+edi]
    ; The narrow 1 needs a transparent column at either side.
    test eax,eax
    jnz .normal
    add esi,10
    inc edi
    mov ecx,9
    jmp .rows
.normal:
    cmp eax,5
    jb .start10
    add esi,9
    jmp .full
.start10:
    add esi,10
.full:
    mov ecx,11
.rows:
    mov edx,32
.copy:
    push ecx
    rep movsb
    pop ecx
    add esi,32
    sub esi,ecx
    add edi,11
    sub edi,ecx
    dec edx
    jnz .copy
.done:
    popad
    ret

; Same zeroed scratch allocation as the game's BMP reader.
; Texture creation consumes the pixels before the next scratch allocation.
make_label:
    push ebx
    push edi
    push dword 2104
    call 0x4991e0
    test eax,eax
    jz .done
    mov ebx,eax
    mov word [ebx],0x4d42
    mov dword [ebx+2],2102
    mov dword [ebx+10],1078
    mov byte [ebx+14],40
    mov byte [ebx+18],32
    mov byte [ebx+22],32
    mov byte [ebx+26],1
    mov byte [ebx+28],8
    mov dword [ebx+34],1024
    mov dword [ebx+46],256
    cmp dword [ebp+valid],1023
    jne .fallback
    push esi
    mov esi,ebp
    lea edi,[ebx+54]
    mov ecx,256
    rep movsd
    lea esi,[ebp+base200]
    mov ecx,256
    rep movsd
    pop esi
    lea edi,[ebx+1078]
    lea eax,[esi-22]
    cmp eax,9
    jne .replace_tens
    ; 300 replaces the hundreds in 200 with the middle of 130.
    mov eax,2
    jmp .compose
.replace_tens:
    add edi,10
.compose:
    push esi
    imul esi,eax,352
    lea esi,[ebp+strips+esi]
    mov edx,32
.row:
    ; At the join keep the brighter outline from either sprite.
    cmp dword [esp],31
    je .replace
    movzx eax,byte [edi]
    movzx ecx,byte [esi]
    mov al,[ebp+eax*4+1]
    cmp al,[ebp+ecx*4+1]
    jbe .replace
    inc esi
    inc edi
    mov ecx,10
    jmp .copy
.replace:
    mov ecx,11
.copy:
    rep movsb
    add edi,21
    dec edx
    jnz .row
    pop esi
    jmp .ready
.fallback:
    ; For nonstandard texture packs keep a legible standalone scale.
    mov dword [ebx+58],0x332f30
    mov dword [ebx+62],0xffffff
    ; Draw 210..290 then 300. BMP rows run bottom up.
    lea edi,[ebx+1078+26*32+2]
    mov eax,2
    cmp esi,31
    jne .hundreds
    inc eax
.hundreds:
    call digit
    add edi,10
    lea eax,[esi-21]
    cmp eax,10
    jb .tens
    xor eax,eax
.tens:
    call digit
    add edi,10
    xor eax,eax
    call digit
    .ready:
    mov eax,ebx
.done:
    pop edi
    pop ebx
    ret

; Each raster row is two pixels tall. Outside stroke first, then fill.
digit:
    pushad
    imul eax,eax,11
    lea ebp,[font+eax]
    mov ebx,1
.pass:
    mov esi,ebp
    mov edi,[esp]
    mov edx,11
.row:
    lodsb
    mov ecx,8
.pixel:
    shl al,1
    jnc .skip
    cmp bl,2
    je .fill
    mov word [edi+31],0x101
    mov byte [edi+33],1
    mov word [edi-65],0x101
    mov byte [edi-63],1
    mov byte [edi-1],1
    mov byte [edi+1],1
    mov byte [edi-33],1
    mov byte [edi-31],1
.fill:
    mov [edi],bl
    mov [edi-32],bl
.skip:
    inc edi
    loop .pixel
    sub edi,72
    dec edx
    jnz .row
    inc ebx
    cmp bl,3
    jb .pass
    popad
    ret
font:
    db 0x7e,0xe7,0xe7,0xe7,0xe7,0xe7,0xe7,0xe7,0xe7,0xe7,0x7e
    db 0x1c,0x7c,0x1c,0x1c,0x1c,0x1c,0x1c,0x1c,0x1c,0x1c,0x1c
    db 0x7e,0xe7,0xe7,0x07,0x0e,0x1c,0x38,0x70,0xe0,0xe0,0xff
    db 0x7e,0xe7,0x07,0x07,0x07,0x3e,0x07,0x07,0x07,0xe7,0x7e
    db 0x0e,0x1e,0x1e,0x3e,0x76,0x76,0xe6,0xff,0x0e,0x0e,0x0e
    db 0xff,0xe0,0xe0,0xe0,0xfe,0x07,0x07,0x07,0x07,0xe7,0x7e
    db 0x7e,0xe7,0xe0,0xe0,0xfe,0xe7,0xe7,0xe7,0xe7,0xe7,0x7e
    db 0xff,0x07,0x07,0x0e,0x0e,0x1c,0x1c,0x38,0x38,0x38,0x38
    db 0x7e,0xe7,0xe7,0xe7,0xe7,0x7e,0xe7,0xe7,0xe7,0xe7,0x7e
    db 0x7e,0xe7,0xe7,0xe7,0xe7,0xe7,0x7f,0x07,0x07,0xe7,0x7e
