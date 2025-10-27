[BITS 16]
[ORG 0x7C00]

start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    
    mov si, msg
    call print_string
    
    finit
    
    fldz                        ; ST(0) = 0.0
    fldz                        ; ST(0) = 0.0, ST(1) = 0.0
    fdiv                        ; ST(0) = 0.0 / 0.0 = NaN
    
    fstp qword [result]
    
    mov si, nan_msg
    call print_string
    
    mov si, result
    add si, 7                   
    mov cx, 8                  
    
print_hex_loop:
    mov al, [si]               
    call print_hex_byte
    dec si
    loop print_hex_loop
    
    mov si, newline
    call print_string
    
    jmp $


print_string:
    pusha
print_string_loop:
    lodsb                       
    or al, al                   
    jz print_string_done
    mov ah, 0x0E               
    mov bh, 0
    int 0x10
    jmp print_string_loop
print_string_done:
    popa
    ret

print_hex_byte:
    pusha
    mov ah, 0x0E
    
    mov cl, al
    shr cl, 4
    call print_hex_nibble
    
    mov cl, al
    and cl, 0x0F
    call print_hex_nibble
    
    popa
    ret

print_hex_nibble:
    cmp cl, 9
    jle print_hex_digit

    add cl, 'A' - 10
    jmp print_hex_char
print_hex_digit:
    
    add cl, '0'
print_hex_char:
    mov al, cl
    int 0x10
    ret

; ===========================
; Data
; ===========================
msg:        db 'Testing NaN without OS...', 13, 10, 0
nan_msg:    db 'NaN = 0x', 0
newline:    db 13, 10, 0

result:     dq 0

times 510-($-$$) db 0
dw 0xAA55
