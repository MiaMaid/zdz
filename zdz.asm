default rel
%define PREFAULT 1

section .date
   align 8
   dot_str:        db ".", 0
   align 8
   color_dir:      db 27, "[1;34m", 0
   color_lnk:      db 27, "[1;36m", 0
   color_fifo:     db 27, "[33m", 0, 0, 0
   color_sock:     db 27, "[1;35m", 0
   color_blk:      db 27, "[1;33m", 0
   color_chr:      db 27, "[1;33m", 0
   color_exec:     db 27, "[1;32m", 0
   color_script:   db 27, "[32m", 0, 0, 0
   color_media:    db 27, "[1;35m", 0
   color_audio:    db 27, "[1;36m", 0
   color_archive:  db 27, "[31m", 0, 0, 0
   color_reg:      db 27, "[0m", 0, 0, 0, 0
   type_tab:       db "?pc?d?b?-?l?s???"
   arrow:          db " >> "
   nl_str:         db 10
   pw_path:        db "/etc/passwd", 0
   err_msg:        db "zdz: cannot access directory", 10
   err_len         equ $ - err_msg

; Flüggegeheimen
C_SCRIPT  equ 1
C_ARCHIVE equ 2
C_EXEC    equ 3
C_MEDIA   equ 4
C_AUDIO   equ 5
%macro EXT 2
    dq %1, %2
%endmacro

   align 4
zero_tab:
   dd 0x0300, 0x036F
   dd 0x200B, 0x200F
   dd 0x20D0, 0x20FF
   dd 0xFE00, 0xFE0F
   dd 0x1F3FB, 0x1F3FF
   dd 0xE0020, 0xE007F
   dd 0, 0
wide_tab:
   dd 0x1100, 0x115F
   dd 0x231A, 0x231B
   dd 0x23E9, 0x23EC
   dd 0x23F0, 0x23F0
   dd 0x23F3, 0x23F3
   dd 0x25FD, 0x25FE
   dd 0x2614, 0x2615
   dd 0x2648, 0x2653
   dd 0x267F, 0x267F
   dd 0x2693, 0x2693
   dd 0x26A1, 0x26A1
   dd 0x26AA, 0x26AB
   dd 0x26BD, 0x26BE
   dd 0x26C4, 0x26C5
   dd 0x26CE, 0x26CE
   dd 0x26D4, 0x26D4
   dd 0x26EA, 0x26EA
   dd 0x26F2, 0x26F3
   dd 0x26F5, 0x26F5
   dd 0x26FA, 0x26FA
   dd 0x26FD, 0x26FD
   dd 0x2705, 0x2705
   dd 0x270A, 0x270B
   dd 0x2728, 0x2728
   dd 0x274C, 0x274C
   dd 0x274E, 0x274E
   dd 0x2753, 0x2755
   dd 0x2757, 0x2757
   dd 0x2795, 0x2797
   dd 0x27B0, 0x27B0
   dd 0x27BF, 0x27BF
   dd 0x2B1B, 0x2B1C
   dd 0x2B50, 0x2B50
   dd 0x2B55, 0x2B55
   dd 0x2E80, 0x303E
   dd 0x3041, 0xA4CF
   dd 0xAC00, 0xD7A3
   dd 0xF900, 0xFAFF
   dd 0xFE30, 0xFE6F
   dd 0xFF00, 0xFF60
   dd 0xFFE0, 0xFFE6
   dd 0x1F300, 0x1F64F
   dd 0x1F680, 0x1F6FF
   dd 0x1F900, 0x1F9FF
   dd 0x1FA70, 0x1FAFF
   dd 0x20000, 0x3FFFD
   dd 0, 0

   align 8
ext_tab:
    EXT 'sh',   C_SCRIPT
    EXT 'py',   C_SCRIPT
    EXT 'gz',   C_ARCHIVE
    EXT 'zip',  C_ARCHIVE
    EXT 'tar',  C_ARCHIVE
    EXT 'rar',  C_ARCHIVE
    EXT 'exe',  C_EXEC
    EXT 'bin',  C_EXEC
    EXT 'mp3',  C_AUDIO
    EXT 'wav',  C_AUDIO
    EXT 'flac', C_AUDIO
    ; photos
    EXT 'png',  C_MEDIA
    EXT 'jpg',  C_MEDIA
    EXT 'jpeg', C_MEDIA
    EXT 'jpe',  C_MEDIA
    EXT 'jfif', C_MEDIA
    EXT 'gif',  C_MEDIA
    EXT 'bmp',  C_MEDIA
    EXT 'webp', C_MEDIA
    EXT 'svg',  C_MEDIA
    EXT 'ico',  C_MEDIA
    EXT 'tif',  C_MEDIA
    EXT 'tiff', C_MEDIA
    EXT 'heic', C_MEDIA
    EXT 'heif', C_MEDIA
    EXT 'avif', C_MEDIA
    EXT 'psd',  C_MEDIA
    EXT 'xcf',  C_MEDIA
    EXT 'raw',  C_MEDIA
    EXT 'cr2',  C_MEDIA
    EXT 'cr3',  C_MEDIA
    EXT 'nef',  C_MEDIA
    EXT 'arw',  C_MEDIA
    EXT 'dng',  C_MEDIA
    EXT 'orf',  C_MEDIA
    EXT 'rw2',  C_MEDIA
    ; video
    EXT 'mp4',  C_MEDIA
    EXT 'm4v',  C_MEDIA
    EXT 'mkv',  C_MEDIA
    EXT 'avi',  C_MEDIA
    EXT 'mov',  C_MEDIA
    EXT 'qt',   C_MEDIA
    EXT 'wmv',  C_MEDIA
    EXT 'flv',  C_MEDIA
    EXT 'f4v',  C_MEDIA
    EXT 'webm', C_MEDIA
    EXT 'mpg',  C_MEDIA
    EXT 'mpeg', C_MEDIA
    EXT 'mpe',  C_MEDIA
    EXT 'm2v',  C_MEDIA
    EXT 'm2ts', C_MEDIA
    EXT 'mts',  C_MEDIA
    EXT '3gp',  C_MEDIA
    EXT '3g2',  C_MEDIA
    EXT 'ogv',  C_MEDIA
    EXT 'vob',  C_MEDIA
    EXT 'divx', C_MEDIA
    dq 0, 0

section .bss
    alignb 4096
ptrs:       resq 1024
outbuf:     resb 4096 - 512
out_limit:  resb 512
outbuf_end:
    alignb 4096
dir_buf:    resb 131072
dir_end:    resb 64

    alignb 64
long_flag:  resb 8
all_flag:   resb 8
pw_len:     resq 1
dir_arg:    resq 1
numbuf:     resb 24
numbuf_end: resb 8
statbuf:    resb 144
recs:       resb 32 * 1024
lnkbuf:     resb 4096
pwbuf:      resb 262144
pwbuf_end:  resb 8

section .text
global _start

_start:
    mov     rcx, [rsp]
    lea     rsi, [rsp + 8]
.arg_next:
    dec     rcx
    jle     .args_done
    add     rsi, 8
    mov     rdx, [rsi]
    cmp     byte [rdx], '-'
    jne     .arg_path
    inc     rdx
    cmp     byte [rdx], '-'
    je      .arg_next
    jmp     .arg_chr
.arg_path:
    cmp     qword [rel dir_arg], 0
    jne     .arg_next
    mov     [rel dir_arg], rdx
    jmp     .arg_next
.arg_chr:
    movzx   eax, byte [rdx]
    test    eax, eax
    jz      .arg_next
    cmp     al, 'l'
    jne     .chk_a
    mov     byte [rel long_flag], 1
    jmp     .arg_skip
.chk_a:
    cmp     al, 'a'
    jne     .arg_skip
    mov     byte [rel all_flag], 1
.arg_skip:
    inc     rdx
    jmp     .arg_chr
.args_done:
    mov     rdi, [rel dir_arg]
    test    rdi, rdi
    jz      .no_chdir
    mov     eax, 80
    syscall
    test    rax, rax
    jns     .no_chdir
    mov     eax, 1
    mov     edi, 2
    lea     rsi, [rel err_msg]
    mov     edx, err_len
    syscall
    mov     eax, 60
    mov     edi, 1
    syscall
.no_chdir:

%if PREFAULT
    mov     eax, 28
    lea     rdi, [rel ptrs]
    mov     esi, 8192 + 4096
    mov     edx, 23
    syscall
%endif

    mov     eax, 2
    lea     rdi, [rel dot_str]
    xor     esi, esi
    xor     edx, edx
    syscall
    test    rax, rax
    js      .exit
    mov     r14, rax

    lea     r8, [rel ptrs]
    lea     rbx, [rel dir_buf]
    xor     r12d, r12d
    xor     r13d, r13d

;MAID PLACE
.read_dir:
    lea     rdx, [rel dir_end]
    sub     rdx, rbx
    cmp     rdx, 1024
    jb      .read_done
    mov     eax, 217
    mov     rdi, r14
    mov     rsi, rbx
    syscall
    test    rax, rax
    jle     .read_done
    mov     rbp, rbx
    add     rbx, rax
    mov     r15, rbx

.parse:
    lea     rsi, [rbp + 19]
    cmp     byte [rsi], '.'
    jne     .take
    cmp     byte [rel all_flag], 0
    je      .next_dirent
.take:
    cmp     r12, 1024
    jge     .next_dirent
    call    str_width
    mov     ecx, eax
    cmp     ecx, 24
    jle     .cap_ok
    mov     ecx, 24
.cap_ok:
    cmp     rcx, r13
    jle     .max_ok
    mov     r13, rcx
.max_ok:
    shl     rax, 32
    lea     rdx, [rbp + 19]
    or      rax, rdx
    mov     [r8 + r12*8], rax
    inc     r12
.next_dirent:
    movzx   eax, word [rbp + 16]
    add     rbp, rax
    cmp     rbp, r15
    jb      .parse
    jmp     .read_dir
.read_done:
    mov     eax, 3
    mov     rdi, r14
    syscall
    cmp     r12, 2
    jl      .layout
    xor     edi, edi
    lea     rsi, [r12 - 1]
    call    quickshotSortirovka

.layout:
    cmp     byte [rel long_flag], 0
    jne     long_list
    push    0
    mov     eax, 16
    mov     edi, 1
    mov     esi, 0x5413
    mov     rdx, rsp
    syscall
    mov     r10d, 80
    test    rax, rax
    js      .width_ok
    movzx   eax, word [rsp + 2]
    test    eax, eax
    jz      .width_ok
    mov     r10d, eax
.width_ok:
    pop     rax
    lea     rcx, [r13 + 2]
    mov     rax, r10
    xor     edx, edx
    div     rcx
    test    rax, rax
    jnz     .cols_ok
    mov     eax, 1
.cols_ok:
    mov     r9, rax
    mov     r10, rcx
    lea     rdi, [rel outbuf]
    xor     ebp, ebp
    xor     ebx, ebx

.print_loop:
    cmp     rbp, r12
    jge     .flush_out
    lea     rax, [rel out_limit]
    cmp     rdi, rax
    jb      .room
    call    flush
.room:
    mov     rax, [r8 + rbp*8]
    mov     r15, rax
    shr     r15, 32
    mov     r13d, eax
    movzx   eax, byte [r13 - 1]
    mov     rdx, r13
    call    pick_color
    mov     rax, [rsi]
    mov     [rdi], rax
    add     rdi, rcx

.copy_filename:
    xor     r14d, r14d
.cf_loop:
    cmp     byte [r13], 0
    jz      .fn_done
    mov     rsi, r13
    call    utf8_char
    cmp     r15, 24
    jle     .copy_char
    lea     rdx, [r14 + r11]
    cmp     rdx, 22
    jg      .truncate
.copy_char:
    mov     al, [r13]
    test    al, al
    jz      .fn_done
    mov     [rdi], al
    inc     r13
    inc     rdi
    dec     ecx
    jnz     .copy_char
    add     r14, r11
    jmp     .cf_loop

.truncate:
    mov     word [rdi], '..'
    add     rdi, 2
    add     r14, 2

.fn_done:
    mov     dword [rdi], 0x6d305b1b
    add     rdi, 4

    mov     rcx, r10
    sub     rcx, r14
    jle     .no_pad
.pad_loop:
    mov     byte [rdi], ' '
    inc     rdi
    dec     rcx
    jnz     .pad_loop
.no_pad:

    inc     rbx
    cmp     rbx, r9
    jl      .next_file
    mov     byte [rdi], 10
    inc     rdi
    xor     ebx, ebx
.next_file:
    inc     rbp
    jmp     .print_loop

.flush_out:
    test    rbx, rbx
    jz      .do_flush
    mov     byte [rdi], 10
    inc     rdi
.do_flush:
    call    flush
.exit:
    mov     eax, 60
    xor     edi, edi
    syscall

flush:
    lea     rsi, [rel outbuf]
    mov     rdx, rdi
    sub     rdx, rsi
    jz      .done
    mov     eax, 1
    mov     edi, 1
    syscall
    lea     rdi, [rel outbuf]
.done:
    ret

quickshotSortirovka:
.top:
    cmp     rdi, rsi
    jge     .ret
    lea     rax, [rdi + rsi]
    shr     rax, 1
    mov     rcx, [r8 + rax*8]
    mov     rdx, [r8 + rsi*8]
    mov     [r8 + rax*8], rdx
    mov     [r8 + rsi*8], rcx
    mov     r11d, ecx
    mov     r9, rdi
    mov     r10, rdi
.scan:
    cmp     r10, rsi
    jge     .scan_end
    mov     rbx, [r8 + r10*8]
    mov     edx, ebx
    mov     ecx, r11d
.cmp:
    mov     al, [rdx]
    mov     r14b, [rcx]
    cmp     al, r14b
    jne     .diff
    test    al, al
    jz      .keep
    inc     rdx
    inc     rcx
    jmp     .cmp
.diff:
    ja      .keep
    mov     rax, [r8 + r9*8]
    mov     [r8 + r9*8], rbx
    mov     [r8 + r10*8], rax
    inc     r9
.keep:
    inc     r10
    jmp     .scan
.scan_end:
    mov     rax, [r8 + r9*8]
    mov     rbx, [r8 + rsi*8]
    mov     [r8 + r9*8], rbx
    mov     [r8 + rsi*8], rax
    push    rsi
    push    r9
    lea     rsi, [r9 - 1]
    call    quickshotSortirovka
    pop     rdi
    inc     rdi
    pop     rsi
    jmp     .top
.ret:
    ret

utf8_char:
    movzx   eax, byte [rsi]
    mov     ecx, 1
    mov     r11d, 1
    cmp     eax, 0xC0
    jb      .ret
    mov     ecx, 2
    and     eax, 0x1F
    cmp     byte [rsi], 0xE0
    jb      .cont
    mov     ecx, 3
    and     eax, 0x0F
    cmp     byte [rsi], 0xF0
    jb      .cont
    mov     ecx, 4
    and     eax, 0x07
.cont:
    mov     edx, 1
.cl:
    shl     eax, 6
    movzx   r11d, byte [rsi + rdx]
    and     r11d, 0x3F
    or      eax, r11d
    inc     edx
    cmp     edx, ecx
    jb      .cl
    lea     rdx, [rel zero_tab]
.z:
    mov     r11d, [rdx]
    test    r11d, r11d
    jz      .zend
    cmp     eax, r11d
    jb      .zn
    cmp     eax, [rdx + 4]
    jbe     .zero
.zn:
    add     rdx, 8
    jmp     .z
.zero:
    xor     r11d, r11d
    ret
.zend:
    lea     rdx, [rel wide_tab]
.w:
    mov     r11d, [rdx]
    test    r11d, r11d
    jz      .narrow
    cmp     eax, r11d
    jb      .wn
    cmp     eax, [rdx + 4]
    jbe     .wide
.wn:
    add     rdx, 8
    jmp     .w
.wide:
    mov     r11d, 2
    ret
.narrow:
    mov     r11d, 1
.ret:
    ret

str_width:
    xor     r9d, r9d
.l:
    cmp     byte [rsi], 0
    je      .done
    call    utf8_char
    add     r9d, r11d
    add     rsi, rcx
    jmp     .l
.done:
    mov     eax, r9d
    ret

pick_color:
    cmp     eax, 8
    je      .regular
    lea     rsi, [rel color_dir]
    cmp     eax, 4
    je      .got
    lea     rsi, [rel color_lnk]
    cmp     eax, 10
    je      .got
    lea     rsi, [rel color_fifo]
    cmp     eax, 1
    je      .got
    lea     rsi, [rel color_sock]
    cmp     eax, 12
    je      .got
    lea     rsi, [rel color_blk]
    cmp     eax, 6
    je      .got
    lea     rsi, [rel color_chr]
    cmp     eax, 2
    je      .got
.plain:
    lea     rsi, [rel color_reg]
    jmp     .got

.regular:
    mov     rsi, rdx
    xor     ecx, ecx
.find_dot:
    mov     al, [rsi]
    test    al, al
    jz      .dot_done
    cmp     al, '.'
    jne     .nd
    mov     rcx, rsi
.nd:
    inc     rsi
    jmp     .find_dot
.dot_done:
    cmp     rcx, rdx
    jbe     .plain
    inc     rcx
    push    0
    xor     r11d, r11d
.pack:
    movzx   eax, byte [rcx + r11]
    test    eax, eax
    jz      .packed
    cmp     r11d, 8
    jae     .too_long
    lea     edx, [rax - 'A']
    cmp     dl, 25
    ja      .store
    or      al, 0x20
.store:
    mov     [rsp + r11], al
    inc     r11d
    jmp     .pack
.too_long:
    add     rsp, 8
    jmp     .plain
.packed:
    pop     rax
    lea     rsi, [rel ext_tab]
.lookup:
    mov     rdx, [rsi]
    test    rdx, rdx
    jz      .plain
    cmp     rdx, rax
    je      .hit
    add     rsi, 16
    jmp     .lookup
.hit:
    mov     rdx, [rsi + 8]
    lea     rsi, [rel color_script]
    cmp     edx, C_SCRIPT
    je      .got
    lea     rsi, [rel color_archive]
    cmp     edx, C_ARCHIVE
    je      .got
    lea     rsi, [rel color_exec]
    cmp     edx, C_EXEC
    je      .got
    lea     rsi, [rel color_media]
    cmp     edx, C_MEDIA
    je      .got
    lea     rsi, [rel color_audio]
.got:
    xor     ecx, ecx
.len:
    cmp     byte [rsi + rcx], 0
    je      .done
    inc     ecx
    jmp     .len
.done:
    ret


; -l

long_list:
    mov     eax, 2
    lea     rdi, [rel pw_path]
    xor     esi, esi
    xor     edx, edx
    syscall
    test    rax, rax
    js      .pw_done
    mov     r14, rax
    lea     r15, [rel pwbuf]
.pw_read:
    lea     rdx, [rel pwbuf_end]
    sub     rdx, r15
    jz      .pw_close
    xor     eax, eax
    mov     rdi, r14
    mov     rsi, r15
    syscall
    test    rax, rax
    jle     .pw_close
    add     r15, rax
    jmp     .pw_read
.pw_close:
    lea     rax, [rel pwbuf]
    sub     r15, rax
    mov     [rel pw_len], r15
    mov     eax, 3
    mov     rdi, r14
    syscall
.pw_done:
    xor     ebp, ebp
    xor     r13d, r13d
    xor     r14d, r14d
.p1:
    cmp     rbp, r12
    jge     .p1_done
    mov     rbx, rbp
    shl     rbx, 5
    lea     rax, [rel recs]
    add     rbx, rax
    mov     dword [rbx + 28], 0
    mov     rax, [r8 + rbp*8]
    mov     esi, eax
    mov     rdi, -100
    lea     rdx, [rel statbuf]
    mov     r10d, 0x100
    mov     eax, 262
    syscall
    test    rax, rax
    js      .p1_next
    mov     rax, [rel statbuf + 48]
    mov     [rbx], rax
    mov     rax, [rel statbuf + 88]
    mov     [rbx + 8], rax
    mov     eax, [rel statbuf + 24]
    mov     [rbx + 16], eax
    mov     esi, [rel statbuf + 28]
    mov     [rbx + 20], esi
    mov     dword [rbx + 28], 1
    call    uid_lookup
    cmp     rcx, r13
    jbe     .p1_o
    mov     r13, rcx
.p1_o:
    mov     rax, [rbx]
    call    u64_dec
    cmp     rcx, r14
    jbe     .p1_next
    mov     r14, rcx
.p1_next:
    inc     rbp
    jmp     .p1
.p1_done:

; P2
    lea     rdi, [rel outbuf]
    xor     ebp, ebp
.p2:
    cmp     rbp, r12
    jge     .p2_done
    mov     rbx, rbp
    shl     rbx, 5
    lea     rax, [rel recs]
    add     rbx, rax
    cmp     dword [rbx + 28], 0
    je      .p2_next
    lea     rax, [rel out_limit]
    cmp     rdi, rax
    jb      .p2_room
    call    flush
.p2_room:
    mov     edx, [rbx + 16]
    mov     eax, edx
    shr     eax, 12
    and     eax, 15
    lea     rcx, [rel type_tab]
    mov     al, [rcx + rax]
    mov     [rdi], al
    inc     rdi
    xor     r9d, r9d
.perm:
    mov     ecx, 6
    lea     eax, [r9 + r9*2]
    sub     ecx, eax
    mov     eax, edx
    shr     eax, cl
    mov     r10b, '-'
    test    al, 4
    jz      .nr
    mov     r10b, 'r'
.nr:
    mov     [rdi], r10b
    mov     r10b, '-'
    test    al, 2
    jz      .nw
    mov     r10b, 'w'
.nw:
    mov     [rdi + 1], r10b
    mov     r11d, 0x800
    mov     ecx, r9d
    shr     r11d, cl
    and     r11d, edx
    test    al, 1
    jz      .nx
    mov     r10b, 'x'
    test    r11d, r11d
    jz      .xdone
    mov     r10b, 's'
    cmp     r9d, 2
    jne     .xdone
    mov     r10b, 't'
    jmp     .xdone
.nx:
    mov     r10b, '-'
    test    r11d, r11d
    jz      .xdone
    mov     r10b, 'S'
    cmp     r9d, 2
    jne     .xdone
    mov     r10b, 'T'
.xdone:
    mov     [rdi + 2], r10b
    add     rdi, 3
    inc     r9d
    cmp     r9d, 3
    jb      .perm

; owner
    mov     byte [rdi], ' '
    inc     rdi
    mov     esi, [rbx + 20]
    call    uid_lookup
    mov     r9, rcx
    rep     movsb
    mov     rcx, r13
    sub     rcx, r9
    jle     .p2_o
    mov     al, ' '
    rep     stosb
.p2_o:

; size
    mov     byte [rdi], ' '
    inc     rdi
    mov     rax, [rbx]
    call    u64_dec
    mov     rdx, r14
    sub     rdx, rcx
    jle     .p2_s
    push    rcx
    mov     rcx, rdx
    mov     al, ' '
    rep     stosb
    pop     rcx
.p2_s:
    rep     movsb

; last zeit
    mov     byte [rdi], ' '
    inc     rdi
    mov     rax, [rbx + 8]
    call    fmt_time
    mov     byte [rdi], ' '
    inc     rdi

; nomen (coloured)
    mov     rax, [r8 + rbp*8]
    mov     r15d, eax
    mov     eax, [rbx + 16]
    shr     eax, 12
    and     eax, 15
    mov     rdx, r15
    call    pick_color
    call    put_bytes
    mov     rsi, r15
    xor     ecx, ecx
.p2_len:
    cmp     byte [rsi + rcx], 0
    je      .p2_len_done
    inc     rcx
    jmp     .p2_len
.p2_len_done:
    call    put_bytes
    lea     rsi, [rel color_reg]
    mov     ecx, 4
    call    put_bytes

; ziel
    mov     eax, [rbx + 16]
    and     eax, 0xF000
    cmp     eax, 0xA000
    jne     .p2_nl
    mov     r9, rdi
    mov     rdi, r15
    lea     rsi, [rel lnkbuf]
    mov     edx, 4096
    mov     eax, 89
    syscall
    mov     rdi, r9
    test    rax, rax
    jle     .p2_nl
    push    rax
    lea     rsi, [rel arrow]
    mov     ecx, 4
    call    put_bytes
    pop     rcx
    lea     rsi, [rel lnkbuf]
    call    put_bytes
.p2_nl:
    lea     rsi, [rel nl_str]
    mov     ecx, 1
    call    put_bytes
.p2_next:
    inc     rbp
    jmp     .p2
.p2_done:
    call    flush
    jmp     _start.exit


put_bytes:
.again:
    test    rcx, rcx
    jz      .ret
    lea     rax, [rel outbuf_end]
    sub     rax, rdi
    jnz     .some
    push    rsi
    push    rcx
    call    flush
    pop     rcx
    pop     rsi
    jmp     .again
.some:
    mov     rdx, rcx
    cmp     rdx, rax
    jbe     .n_ok
    mov     rdx, rax
.n_ok:
    sub     rcx, rdx
    push    rcx
    mov     rcx, rdx
    rep     movsb
    pop     rcx
    jmp     .again
.ret:
    ret

u64_dec:
    lea     rsi, [rel numbuf_end]
    mov     ecx, 10
.d:
    xor     edx, edx
    div     rcx
    add     dl, '0'
    dec     rsi
    mov     [rsi], dl
    test    rax, rax
    jnz     .d
    lea     rcx, [rel numbuf_end]
    sub     rcx, rsi
    ret

uid_lookup:
    mov     r11d, esi
    lea     r9, [rel pwbuf]
    mov     r10, [rel pw_len]
    add     r10, r9
.line:
    cmp     r9, r10
    jae     .nf
    mov     rsi, r9
.f1:
    cmp     r9, r10
    jae     .nf
    movzx   eax, byte [r9]
    inc     r9
    cmp     al, ':'
    je      .f2
    cmp     al, 10
    jne     .f1
    jmp     .line
.f2:
    cmp     r9, r10
    jae     .nf
    movzx   eax, byte [r9]
    inc     r9
    cmp     al, ':'
    je      .f3
    cmp     al, 10
    jne     .f2
    jmp     .line
.f3:
    mov     rcx, r9
    xor     edx, edx
.f3l:
    cmp     r9, r10
    jae     .nf
    movzx   eax, byte [r9]
    sub     eax, '0'
    cmp     eax, 9
    ja      .f3end
    imul    rdx, rdx, 10
    add     rdx, rax
    inc     r9
    jmp     .f3l
.f3end:
    cmp     r9, rcx
    je      .skip
    cmp     byte [r9], ':'
    jne     .skip
    cmp     rdx, r11
    jne     .skip
    xor     ecx, ecx
.len:
    cmp     byte [rsi + rcx], ':'
    je      .lend
    inc     rcx
    jmp     .len
.lend:
    cmp     rcx, 64
    jbe     .ret
    mov     ecx, 64
.ret:
    ret
.skip:
    cmp     r9, r10
    jae     .nf
    movzx   eax, byte [r9]
    inc     r9
    cmp     al, 10
    jne     .skip
    jmp     .line
.nf:
    mov     eax, r11d
    jmp     u64_dec

fmt_time:
    cqo
    mov     rcx, 86400
    idiv    rcx
    test    rdx, rdx
    jns     .pos
    add     rdx, 86400
    dec     rax
.pos:
    mov     r9, rdx
    add     rax, 719468
    jns     .zok
    xor     eax, eax
.zok:
    xor     edx, edx
    mov     ecx, 146097
    div     rcx
    mov     r10, rax
    mov     rsi, rdx
    mov     rax, rsi
    xor     edx, edx
    mov     ecx, 1460
    div     rcx
    mov     r11, rsi
    sub     r11, rax
    mov     rax, rsi
    xor     edx, edx
    mov     ecx, 36524
    div     rcx
    add     r11, rax
    mov     rax, rsi
    xor     edx, edx
    mov     ecx, 146096
    div     rcx
    sub     r11, rax
    mov     rax, r11
    xor     edx, edx
    mov     ecx, 365
    div     rcx
    imul    r10, r10, 400
    add     r10, rax
    mov     r11, rax
    xor     edx, edx
    mov     ecx, 100
    div     rcx
    mov     rcx, rax
    imul    rax, r11, 365
    mov     rdx, r11
    shr     rdx, 2
    add     rax, rdx
    sub     rax, rcx
    sub     rsi, rax
    lea     rax, [rsi + rsi*4 + 2]
    xor     edx, edx
    mov     ecx, 153
    div     rcx
    mov     r11, rax
    imul    rax, rax, 153
    add     rax, 2
    xor     edx, edx
    mov     ecx, 5
    div     rcx
    sub     rsi, rax
    inc     rsi
    cmp     r11, 10
    jb      .m_lt
    sub     r11, 9
    jmp     .m_done
.m_lt:
    add     r11, 3
.m_done:
    cmp     r11, 2
    ja      .y_ok
    inc     r10
.y_ok:
    mov     rax, r10
    xor     edx, edx
    mov     ecx, 10000
    div     rcx
    mov     rax, rdx
    xor     edx, edx
    mov     ecx, 100
    div     rcx
    mov     r10, rdx
    call    put2
    mov     rax, r10
    call    put2
    mov     byte [rdi], '-'
    inc     rdi
    mov     rax, r11
    call    put2
    mov     byte [rdi], '-'
    inc     rdi
    mov     rax, rsi
    call    put2
    mov     byte [rdi], ' '
    inc     rdi
    mov     rax, r9
    xor     edx, edx
    mov     ecx, 3600
    div     rcx
    mov     r9, rdx
    call    put2
    mov     byte [rdi], ':'
    inc     rdi
    mov     rax, r9
    xor     edx, edx
    mov     ecx, 60
    div     rcx
    call    put2
    ret

put2:
    xor     edx, edx
    mov     ecx, 10
    div     rcx
    add     al, '0'
    add     dl, '0'
    mov     [rdi], al
    mov     [rdi + 1], dl
    add     rdi, 2
    ret
