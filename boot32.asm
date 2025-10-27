[BITS 16]
[ORG 0x7C00]

start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    
    ; Clean display
    mov ax, 0x0003
    int 0x10
    
    ; Print msg
    mov si, msg
    call print
    
    ; FPU
    finit
    fldz
    fldz
    fdiv
    fstp qword [result]
    
    ; print 8 bits 
    mov bx, result
    add bx, 7              
    mov cx, 8              
    
print_all_bytes:
    mov al, [bx]           
    
    ; upper 4 bits
    push ax
    shr al, 4
    call print_nibble
    
    ; lower 4 bits
    pop ax
    and al, 0x0F
    call print_nibble
    
    dec bx                 
    dec cx                  
    jnz print_all_bytes     
    
    mov al, 13
    call print_char
    mov al, 10
    call print_char
    
    jmp $

print:
    pusha
.loop:
    lodsb
    or al, al
    jz .done
    call print_char
    jmp .loop
.done:
    popa
    ret

print_char:
    pusha
    mov ah, 0x0E
    mov bh, 0
    int 0x10
    popa
    ret

print_nibble:
    pusha
    and al, 0x0F            
    add al, '0'
    cmp al, '9'
    jle .ok
    add al, 7               
.ok:
    call print_char
    popa
    ret

msg:    db 'NaN = 0x', 0
result: times 8 db 0      

times 510-($-$$) db 0
dw 0xAA55
