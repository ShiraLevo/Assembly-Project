IDEAL
BG equ 0d
GAME_w equ 320
RED      equ 15d
WHITE    equ 7d
BLACK    equ 0d
BROWN    equ 11d
BEIGE    equ ?
BLUE     equ 4d
WATER    equ 254d
YELLOW   equ 55d
GREEN    equ 2d
GREY     equ 9d
openScreenPhoto_width=320
openScreenPhoto_heigth=200
EndScreenPhoto_width=320
EndScreenPhoto_heigth=200
chicken_WIDTH = 16
chicken_HEIGHT = 20
orangeCar_WIDTH = 18
orangeCar_HEIGHT = 17
yes_width =20
yes_height =20
no_width =20
no_height =20
chickenPlaceY1 = 6
chickenPlaceY2= 70
chickenPlaceY3 = 110
tree_width=15
tree_height=15
changingValues equ 0
MODEL small
STACK 100h
DATASEG
RndCurrentPos dw start
; --------------------------



FILE_NAME_IN_OrangeCar equ 'OrgCar.bmp'
FILE_NAME_IN_BlueCar  equ 'blueCar.bmp'
FILE_NAME_IN_BlackCar1 equ 'del1car.bmp'
FILE_NAME_IN_BlackCar2 equ 'del2car.bmp'
FILE_NAME_IN_BlackCar3 equ 'del3car.bmp'
FILE_NAME_IN_openScreen equ 'open.bmp'
FILE_NAME_IN_EndScreen equ 'ScreenE.bmp'
FILE_NAME_delChick equ 'delChick.bmp'
FILE_WON equ 'won.bmp'
FILE_TREE equ 'tree.bmp'
BMP_line   db 320 dup (0)
BMP_screen_line db 324 dup (0)


bmp_FileName_OrangeCar 	db FILE_NAME_IN_OrangeCar ,0
bmp_FILE_NAME_BlueCar  db FILE_NAME_IN_BlueCar ,0

bmp_FILE_NAME_BlackCar1 db FILE_NAME_IN_BlackCar1,0
bmp_FILE_NAME_BlackCar2 db FILE_NAME_IN_BlackCar2,0
bmp_FILE_NAME_BlackCar3 db FILE_NAME_IN_BlackCar3,0
bmp_FileName_open_Screen db FILE_NAME_IN_openScreen ,0
bmp_FileName_End_Screen db FILE_NAME_IN_EndScreen ,0

bmp_FileName_won db FILE_WON,0
bmp_FILE_TREE db FILE_TREE,0
bmp_Handle	dw ? 
bmp_Header 	    db 54 dup(0)
bmp_Palette 	db 400h dup (0)
SmallPicName db 'Pic48X78.bmp',0
BMP_file_error_message db 'Error At Opening Bmp File ',FILE_NAME_IN_OrangeCar, 0dh, 0ah,'$'
CYCLES equ 3000;the cx value in loopdelay
BMP_error_file  db 0
Bmp_x dw ?
Bmp_y dw ?
Bmp_H dw ?
Bmp_W dw ?
middleCar dw 8
blueCar_x dw 250
blueCar_y dw 30 
orangeCar_x dw 150
orangeCar_y dw 30
blueCar2_x dw 250
blueCar2_y dw 87 
orangeCar2_x dw 100
orangeCar2_y dw 87
blueCar3_x dw 250
blueCar3_y dw 144 
orangeCar3_x dw 20
orangeCar3_y dw 144
Chicken_x dw 160
Chicken_Y dw 170
direction db 5;0=up,1=right,2=down,3=left
speed db 4
carMoveTick dw 0
BluecarMoveTick dw 0
tickMax equ 8
tickMaxRaft equ 3
tickRaft db 0
tickMainLoop dw 0
carsSpeed1 db 2
carsSpeed2 db 3
carsSpeed3 db 2

BluecarsSpeed1 dw 1
BluecarsSpeed2 dw 2
BluecarsSpeed3 dw 1
;GAME
;coins 10*8
coins db  2 dup (BROWN) , 6 dup (YELLOW) , 2 dup (BROWN)
	  db  2 dup (BROWN) , 6 dup (YELLOW) , 2 dup (BROWN)
	  db  3 dup (YELLOW), 4 dup (RED)    , 3 dup (YELLOW)
	  db  3 dup (YELLOW), 1 dup (RED)    , 6 dup (YELLOW)
	  db  3 dup (YELLOW), 1 dup (RED)    , 6 dup (YELLOW)
	  db  3 dup (YELLOW), 4 dup (RED)    , 3 dup (YELLOW)
	  db  2 dup (YELLOW) , 6 dup (YELLOW) , 2 dup (YELLOW)
	  db  2 dup (YELLOW) , 6 dup (YELLOW) , 2 dup (YELLOW)
	  
	  
chicken   db 6  dup(BG)    , 3 dup(YELLOW), 7 dup(BG) ; 16*20
          db 6  dup(BG)    , 3 dup(YELLOW), 7 dup(BG)
		  db 5  dup(BG)    , 5 dup(RED)   , 6 dup(BG)
		  db 5  dup(BG)    , 5 dup(RED)   , 6 dup(BG)
		  db 1 dup (BG)    , 4 dup(WHITE) , 5 dup(RED), 4 dup(WHITE),2 dup (BG) 
		  db 1 dup (BG)    , 4 dup(WHITE) , 5 dup(RED), 4 dup(WHITE),2 dup (BG)  
		  db 1 dup (BG)    , 4 dup(WHITE) , 5 dup(RED), 4 dup(WHITE),2 dup (BG)  
		  db 1 dup (BG)    , 4 dup(WHITE) , 5 dup(RED), 4 dup(WHITE),2 dup (BG)  
		  db 1 dup (BG)    , 13 dup(WHITE), 2 dup (BG)
		  db 1 dup (BG)    , 13 dup(WHITE), 2 dup (BG)
		  db 1 dup (bg)    , 13 dup(WHITE), 2 dup (BG)
		  db 4 dup (WHITE) , 7 dup(GREY)  , 4 dup(WHITE),1 dup(BG)
		  db 4 dup (WHITE) , 7 dup(GREY)  , 4 dup(WHITE),1 dup(BG)
		  db 4 dup (WHITE) , 7 dup(GREY)  , 4 dup(WHITE),1 dup(BG)
		  db 15 dup(WHITE) ,1 dup(BG)
		  db 15 dup(WHITE) ,1 dup(BG)
		  db 15 dup(WHITE) ,1 dup(BG)
		  db 5  dup(BG) , 5 dup(WHITE), 6 dup(BG)
		  db 5  dup(BG) , 5 dup(WHITE), 6 dup(BG)
		  db 6  dup(BG) , 3 dup(WHITE), 7 dup(BG)
BlackChicken db 16 dup(BG);16*20
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 db 16 dup(BG)
			 
			 
		  
raft    db 20 dup (BROWN)  ;20*18
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		db 20 dup (BROWN)
		
		
RemoveRafts db 20 dup (WATER)  ;20*18
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			db 20 dup (WATER)
			
			
		
tree1x dw 70
tree1y dw 10 
tree2x dw 170
tree2y dw 10
tree3x dw 180
tree3y dw 70
tree4x dw 100
tree4y dw 70
tree5x dw 200
tree5y dw 107
tree6x dw 0
tree6y dw 107

raft1X dw 10	
raft1Y dw 52	
raft2X dw 70	
raft2Y dw 52	
raft3X dw 120	
raft3Y dw 52
raft4X dw 200	
raft4Y dw 52
raft5X dw 0	
raft5Y dw 125
raft6X dw 80	
raft6Y dw 125
raft7X dw 150
raft7Y dw 125	
raft8X dw 220
raft8Y dw 125	


endThisGame db 0
x1 dw 1
y1 dw 1
color2 db 13
lengtht dw 5
widtht dw 5
IfChickenMoved db 1; 1 false,0 true. 
playerGotToTop db  1; 1 false,0 true. 
ScrLine db 320 + 4 dup(?)
hasScoredY1 db 0  ; Flag for Y1 0 means no score has been given for this position
hasScoredY2 db 0  ; Flag for Y2
hasScoredY3 db 0  ; Flag for Y3
buffer db 0h     ; Buffer for reading characters from the file
keepBuffer db "xxx",'$'
ScoreFileName db 'score.txt', 0
score dw 0
bestScore dw 0
realyWon db 0
handle dw ?
scoreBuffer db "xxx",'$'
bytesRead dw ?

Do_Continue db "enter space to exit",'$'
Add2Cars db 0; 1 add car,0 dont
IsBlueCar1 db 0
IsBlueCar2 db 0
IsBlueCar3 db 0
transparent db 0
; Your variables here
; --------------------------

CODESEG
start:
	mov ax, @data
	mov ds, ax
; --------------------------

	call GraphicMode

loopMainGame:
	call OpeningScreen
	call SeaAndSideWalk
	call drawTrees
	call BrownRaft
    ; לולאה ראשית
    mainLoop:
		inc [carMoveTick]
		
        call road   ; ציור הכביש (אם נדרש)
		

		
		 ;הזזת המטריצה
		call MoveChicken
		; הזזת המכונית  המקוריות
		call Delete3Cars
		call MoveLeftCars
		call Draw3Cars
		;אם עלה שלב מוסיפים עוד מכוניות
		cmp [Add2Cars],1
		jne dontMoveBlues
CheckIfMoveBlues:	    
		call checkMoveBlue;the blue cars will move only when the orange car reached at least one time to the right side
		 inc [BluecarMoveTick]
		 cmp [BluecarMoveTick],tickMax
		 jne dontMoveBlues
		mov [BluecarMoveTick],0
startMoving1:
		cmp [IsBlueCar1],1
		jne  startMoving2
		call DeleteBlueCar1
		call MoveBlueCar1
		call DrawBlueCar1
startMoving2:
		cmp [IsBlueCar2],1
		jne  startMoving3
		call DeleteBlueCar2
		call MoveBlueCar2
		call DrawBlueCar2
startMoving3:
		cmp [IsBlueCar3],1
		jne  dontMoveBlues
		call DeleteBlueCar3
		call MoveBlueCar3
		call DrawBlueCar3
dontMoveBlues:
		

        cmp [IfChickenMoved],0
		je DrawScreenAgain
		jmp DontDraw
DrawScreenAgain:
		call SeaAndSideWalk
		call BrownRaft
		call drawTrees
		
		mov [IfChickenMoved],1
DontDraw:
		
        ; בדיקת התנגשות
        call CheckIf_Chicken_RanOver
		cmp [Add2Cars],1
		je checkBlues
		jmp skipIt
checkBlues:
		call CheckIf_Chicken_RanOverBy_BlueCar
skipIt:
		
		cmp [endThisGame],1
		je jmpEndGame
        ; בדיקת לחיצות מקשים 
        mov ah, 1   
        int 16h
        jz noKeyPress

        mov ah, 0   
        int 16h

        cmp ah, 4dh
        je goRight
        cmp ah, 4bh
        je goLeft
        cmp ah, 48h
        je goUp
        cmp ah, 50h
        je goDown
        cmp ah, 1   ; Esc
        je myExit 

    noKeyPress:
		
		 inc [tickMainLoop]
		 cmp [tickMainLoop],500
		 jne noKeyPress
        jmp mainLoop 

	
	
	 ; ... [המשך הקוד של תגובות לקלידים] ...
GoRight:
	mov [direction],1
	jmp mainLoop

GoLeft:
	mov [direction],3
	jmp mainLoop
	
GoUp:
	mov [direction],0
	jmp mainLoop
	
GoDown:
	mov [direction],2
	jmp mainLoop
	

	
 myExit:
jmpEndGame:
	call ClearScreen
	call ScoreFileChanges
	cmp [realyWon],1
	je printWon
	call ScreenEndPhoto
	mov [Add2Cars],0
	
	
	jmp jamp
printWon:
	call printWinScreen
jamp:
	call ExitGame


	; --------------------------
	
	
;check if we can start moving the blue raft,because we want to have a space between the orange car and the blue one
proc checkMoveBlue
		
		cmp [orangeCar_x],280
		jae StartDrawingBlueCar1
		cmp [orangeCar2_x],280
		jae StartDrawingBlueCar2
		cmp [orangeCar3_x],280
		jae StartDrawingBlueCar3
		jmp @@end
StartDrawingBlueCar1:
		mov [IsBlueCar1],1
		jmp @@end
StartDrawingBlueCar2:
		mov [IsBlueCar2],1
		jmp @@end
StartDrawingBlueCar3:
		mov [IsBlueCar3],1
@@end:
ret
endp checkMoveBlue
;undraw the current rafts
proc UnDrawRafts
	
	
	push [raft1x]
	push [raft1Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft2x]
	push [raft2Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft3x]
	push [raft3Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft4x]
	push [raft4Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft5x]
	push [raft5Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft6x]
	push [raft6Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	
	push [raft7x]
	push [raft7Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
	push [raft8x]
	push [raft8Y]
	push 20
	push 18
	push offset RemoveRafts
	push 0
	call DrawMatrixAt
ret
endp UnDrawRafts

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: drawTrees
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; draw trees on green field, if player got to the top screen the trees will change a x place
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc drawTrees
	;every time the chicken gets to the top, the raft are changing place.
	push bx
	push dx
	cmp [playerGotToTop],0
	je @@changex

	push offset bmp_FILE_TREE
	push [tree1x]
	push [tree1y]
	push tree_width
	push tree_height
	call RenderBmp
	
	push offset bmp_FILE_TREE
	push [tree2x]
	push [tree2y]
	push tree_width
	push tree_height
	call RenderBmp
	
	push offset bmp_FILE_TREE
	push [tree3x]
	push [tree3y]
	push tree_width
	push tree_height
	call RenderBmp
	jmp @@here
@@changex:
	jmp @@changex2
@@here:
	
	push offset bmp_FILE_TREE
	push [tree4x]
	push [tree4y]
	push tree_width
	push tree_height
	call RenderBmp
	
	push offset bmp_FILE_TREE
	push [tree5x]
	push [tree5y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
	push offset bmp_FILE_TREE
	push [tree6x]
	push [tree6y]
	push tree_width
	push tree_height
	call RenderBmp
	jmp @@end
@@changex2:

	
	push offset bmp_FILE_TREE
	mov bx,40
	mov dx,100
	call RandomByCsWord
	mov [tree1x],ax
	push [tree1x]
	push [tree1y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
	push offset bmp_FILE_TREE
	mov bx,140
	mov dx,300
	call RandomByCsWord
	mov [tree2x],ax
	push [tree2x]
	push [tree2y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
	
	push offset bmp_FILE_TREE
	mov bx,0
	mov dx,150
	call RandomByCsWord
	mov [tree3x],ax
	push [tree3x]
	push [tree3y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
	push offset bmp_FILE_TREE
	mov bx,200
	mov dx,300
	call RandomByCsWord
	mov [tree4x],ax
	push [tree4x]
	push [tree4y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
	push offset bmp_FILE_TREE
	mov bx,0
	mov dx,100
	call RandomByCsWord
	mov [tree5x],ax
	push [tree5x]
	push [tree5y]
	push tree_width
	push tree_height
	call RenderBmp

	
	push offset bmp_FILE_TREE
	mov bx,160
	mov dx,280
	call RandomByCsWord
	mov [tree6x],ax
	push [tree6x]
	push [tree6y]
	push tree_width
	push tree_height
	call RenderBmp
	
	
@@end:	
	pop dx
	pop bx


ret
endp drawTrees
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: printWinScreen
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; If the player has reached 1000 points or more, a victory screen will show
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc printWinScreen
	push offset bmp_FileName_won
	push 0
	push 0
	push EndScreenPhoto_width
	push EndScreenPhoto_heigth
	call RenderBmp          ; Draw the background image once
@@waitForExit:
    mov ah, 1
    int 16h              ; Check if a key is pressed
    jz @@waitForExit     ; If no key is pressed, loop

    mov ah, 0
    int 16h              ; Get the key press
	cmp ah, 1         
    je @@exit            ; exit the loop
    jmp @@waitForExit    ; Otherwise, keep waiting for key press
@@exit:
	call ClearScreen
ret
endp printWinScreen
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: ScreenEndPhoto
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; Draws a game end screen with the score
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc ScreenEndPhoto
		 ;Set up the screen only once outside the loop
	push offset bmp_FileName_End_Screen
	push 0
	push 0
	push EndScreenPhoto_width
	push EndScreenPhoto_heigth
	call RenderBmp          ; Draw the background image once
	
	
	; Show initial scores
	mov ah, 2
	mov bh, 0
	mov dh, 11
	mov dl, 23
	int 10h                 ; Set cursor position for score
	mov ax, [score]
	call ShowAxDecimal      ; Display score

	mov ah, 2
	mov bh, 0
	mov dh, 15
	mov dl, 23
	int 10h                 ; Set cursor position for best score
	mov ax, [bestScore]
	call ShowAxDecimal      ; Display best score
	
	mov ah, 2
	mov bh, 0
	mov dh, 17
	mov dl, 13
	int 10h                 ; Set cursor position for best score
	mov dx,offset Do_Continue      
	mov ah,09h
	int 21h
	
; Enter key press detection loop
	
	
@@waitForExit:
    mov ah, 1
    int 16h              ; Check if a key is pressed
    jz @@waitForExit     ; If no key is pressed, loop

    mov ah, 0
    int 16h              ; Get the key press
    cmp ah, 39h          
    je @@end            ; exit the loop
    jmp @@waitForExit    ; Otherwise, keep waiting for key press


	

@@end:
	call ClearScreen
	ret
endp ScreenEndPhoto
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: ScoreFileChanges
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; opens a file of the record of the points and reads it.
;If the current score is greater than the score in the file then the current score is written to the file
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc ScoreFileChanges
	
@@openFile:
	;read the score file and compare with this score, if the current score is bigger replace.
	mov ah,3Dh
	mov al ,2h
	mov dx,offset ScoreFileName
	int 21h
	jc @@error
	mov [handle],ax
	;;;;;;;;;;;;;;;;;;;;
	;read the file and put in keepbuffer the string of what is in the file
	xor si,si
lread:
	mov ah,3fh
	mov bx,[handle]
	mov cx,1
	mov dx,offset buffer
	int 21h
	jc @@error2
	cmp ax,0;no bytes were read 
	je stringToNumber
	mov bl,[buffer]
	mov [keepBuffer+si],bl
	inc si
	jmp lread
	;make the string to number and save it in ax
stringToNumber:
	xor si,si
	mov si,offset keepBuffer
	xor ax,ax
Real_end_convert:	
    mov cl,[si]  ; Load byte from buffer
    cmp cl, '0'
    jb CheckIfBestScoreHaveChanged      ; Break loop if character is not a digit
    cmp cl, '9'
    ja CheckIfBestScoreHaveChanged      ; Break loop if character is not a digit
    sub cl, '0'         ; Convert ASCII character to integer ('0' -> 0, '1' -> 1, ..., '9' -> 9)
	
	mov bx,10
	mul bx          ; Multiply ax by bx, result in dx:ax (for 16-bit multiplies)  
    add ax, cx          ; Add the new digit
    inc si              ; Move to next character in buffer
    jmp Real_end_convert
	
@@error:
	call ShowAxDecimal
	jmp @@end
@@error2:
	call ShowAxDecimal
	jmp @@end
CheckIfBestScoreHaveChanged:
							; Now AX contains the integer value of the ASCII string in the buffer
							;call ShowAxDecimal
	cmp [score],ax
	jb printTheBestScore	; we dont change the file unless the score is bigger
	
	cmp [score],1000d
	jae Wonn
	mov ax, [score] 	    ; Load the number into AX
    mov cx, 10              ; Set up the division factor
	mov bp, sp 
convert_loop2:
	inc [bytesRead]
    xor dx, dx                   ; Clear DX before division (important for DIV)
    div cx                       ; Divide AX by 10, remainder in DX
    add dl, '0'                  ; Convert the remainder to an ASCII character
    push dx                      ; Push ASCII character onto the stack
    test ax, ax                  ; Check if the quotient in AX is zero
    jnz convert_loop2             ; If not zero, there are more digits

    mov di, offset scoreBuffer  ; DI points to the buffer start
retrieve_from_stack:
    pop ax                       ; Pop the top of the stack into AX
    mov [di], al                 ; Move the character from AL to the buffer
    inc di                       ; Increment DI to point to the next byte in the buffer
    cmp sp, bp                   ; Compare stack pointer with base pointer
    jne retrieve_from_stack      ; If not back to base pointer, there are more characters

	
	mov ah,42h					;write in the Start of the file
	mov al,0h
	mov cx,0
	mov dx,0
	mov bx,[handle]
	int 21h
	;write to file the best score yet
	mov ah,40h
	mov bx,[handle]
	mov cx,[bytesRead]
	mov dx,offset scoreBuffer
	int 21h
	mov bx,[score]
	mov [bestScore],bx
	jmp @@end
printTheBestScore:
	mov [bestScore],ax
	jmp @@end
Wonn:
	mov bx,[score]
	mov [bestScore],bx
	mov [realyWon],1
@@end:
	mov ah,3eh; close file
	mov bx,[handle]
	int 21h
	ret
endp ScoreFileChanges

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: OpeningScreen
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; print opening screen until the player press space,then clear screen and back to main game
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc OpeningScreen
@@printScreen:
	push offset bmp_FileName_open_Screen
	push 0
	push 0
	push openScreenPhoto_width
	push openScreenPhoto_heigth
	call RenderBmp
	
	mov ah, 1   
    int 16h
    jz @@printScreen

    mov ah, 0   
    int 16h

	cmp ah,39h
	je startGame
	jmp @@printScreen
startGame:
	call ClearScreen
	
ret
endp OpeningScreen

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: BrownRaft
;
; Arguments:
;  stack - 
;
; Returns:
;  none
;
; Description:
; draw brown raft in the water , if player got to the top screen the raft will change a x place
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc BrownRaft
;up row rafts
;every time the chicken gets to the top, the raft are changing place.
	push bx
	push dx
	cmp [playerGotToTop],0
	je @@changex
	push [raft1X]
	push [raft1Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	push [raft2X]
	push [raft2Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	jmp @@here
@@changex:
	jmp @@changex2
@@here:
	push [raft3X]
	push [raft3Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	
	push [raft4X]
	push [raft4Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
jmp @@here2
@@changex2:
	jmp @@changex3
@@here2:
	push [raft5X]
	push [raft5Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	push [raft6X]
	push [raft6Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	push [raft7X]
	push [raft7Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	push [raft8X]
	push [raft8Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	jmp @@end
@@changex3:

	mov bx,0
	mov dx,40
	call RandomByCsWord
	mov [raft1x],ax
	push [raft1x]
	push [raft1Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,90
	mov dx,130
	call RandomByCsWord
	mov [raft2x],ax
	push [raft2x]
	push [raft2Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,180
	mov dx,240
	call RandomByCsWord
	mov [raft3x],ax
	push [raft3x]
	push [raft3Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,270
	mov dx,300
	call RandomByCsWord
	mov [raft4x],ax
	push [raft4x]
	push [raft4Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,0
	mov dx,40
	call RandomByCsWord
	mov [raft5x],ax
	push [raft5x]
	push [raft5Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt

	mov bx,90
	mov dx,130
	call RandomByCsWord
	mov [raft6x],ax
	push [raft6x]
	push [raft6Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,180
	mov dx,240
	call RandomByCsWord
	mov [raft7x],ax
	push [raft7x]
	push [raft7Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
	
	mov bx,270
	mov dx,300
	call RandomByCsWord
	mov [raft8x],ax
	push [raft8x]
	push [raft8Y]
	push 20
	push 18
	push offset raft
	push 0
	call DrawMatrixAt
@@end:	
	pop dx
	pop bx

ret
endp BrownRaft


proc DrawVerticalLine
	mov cx,[widtht]
	mov di,0
lline2:
	push cx
	mov bh,0h
	mov cx,[x1]
	mov dx,[y1]
	add dx,di
	mov al,[color2]
	mov ah,0ch
	int 10h
	inc di
	pop cx
	loop lline2
	
ret
endp DrawVerticalLine
proc DrawFullRect
	mov cx,[lengtht]
lfull:
	push cx
	call DrawVerticalLine
	inc [x1]
	pop cx
	loop lfull
ret
endp DrawFullRect
proc drawPalete
	mov cx, 16
	mov di, 0
	xor ax, ax
	mov al, [color2]
	push ax
	mov bx, 0
	mov [color2], 0
loop2:
	push cx
	mov bx, [y1]
	add bx, 6
	mov [y1], bx
	mov cx, 16
	mov [x1], 1
loopl:
	push cx
	call DrawFullRect
	inc [color2]
	mov bx, [x1]
	add bx, 1
	mov [x1], bx
	mov bx, 0
	inc bl
	pop cx
	loop loopl
	pop cx
	loop loop2
	pop ax
	mov [color2], al
	
ret
endp drawPalete
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Procedure:road
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
;  draw pixel of chosen color in screen for the road
;
; Registers:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc road
; limits of the road
	
	push 0;x
	push 143;y
	push 319;len
	push 8;color
	call DrawHorizontalLine
	push 0;x
	push 154;y
	push 319;len
	push 3;color
	call DrawHorizontalLine
	push 0
	push 164
	push 319
	push 8
	call DrawHorizontalLine
	push 0;x
	push 29;y
	push 319;len
	push 8;color
	call DrawHorizontalLine
	push 0
	push 51
	push 319
	push 8
	call DrawHorizontalLine
	push 0
	push 87
	push 319
	push 8
	call DrawHorizontalLine
	push 0
	push 107
	push 319
	push 8
	call DrawHorizontalLine
	
	push 0;x
	push 97;y
	push 319;len
	push 7;color
	call DrawHorizontalLine
	

	push 0;x
	push 40;y
	push 319;len
	push 1;color
	call DrawHorizontalLine
	ret 
endp road
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Procedure:DrawMatrixAt
; Arguments:
;  stack - (x, y, width, height, offset of matrix, transparency flag)
;
; Returns:
;  none
;
; Description:
;  Draws a matrix at the specified position with optional transparency.
;
; Registers:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
x          equ [word bp + 14]
y          equ [word bp + 12]
w          equ [word bp + 10]
h          equ [word bp + 8 ]
matrix     equ [word bp + 6 ]
transparent_flag equ [word bp + 4 ]
proc DrawMatrixAt
	push bp
    mov bp, sp

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    push x
    push y
    call PosToOffset

    mov ax, 0A000h
    mov es, ax
    cld

    mov si, matrix
    
    mov cx, h
    mov dx, w
@@l:
        push cx
        mov cx, dx

@@l2:
         mov al, [si]
         cmp transparent_flag, 0
         je @@skip_skip_color
            cmp al, BG
            je @@cont
@@skip_skip_color:
            mov [es:di], al

@@cont:
                inc si
                inc di
        loop @@l2

        sub di, dx
        add di, GAME_w
        pop cx
    loop @@l
@@ret:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    pop bp
    ret 12  ; Adjust the return value to reflect the additional argument

endp DrawMatrixAt

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: AddPointsToPlayer
;
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
;if the chicken got to the next green ground, the player gets points.
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

proc AddPointsToPlayer
	push ax
	cmp [chicken_Y], chickenPlaceY1          ; Compare chicken's Y with Y1
	jne @@CheckY2                 			; Go to check Y2
	cmp [hasScoredY1], 0  					; Check if scored for Y1
	jne @@end 							; Jump if not equal, no score increment needed
	add [score],10 
	mov [hasScoredY1], 1   					; Set flag for Y1
	jmp @@add
@@CheckY2:
	cmp [chicken_Y], chickenPlaceY2  
	jne @@CheckY3                		   
	cmp  [hasScoredY2], 0   			    
	jne @@end
	add [score],10   	; Increment score	
	mov  [hasScoredY2], 1   
	jmp @@add
@@CheckY3:
	cmp [chicken_Y], chickenPlaceY3      
	jne @@end                
	cmp [hasScoredY3], 0   
	jne @@end
	add [score],10                
	mov [hasScoredY3], 1  

@@add:
	
	mov ah, 2
	mov bh, 0
	mov dh, 0
	mov dl, 0
	int 10h
	mov ax,[score]
	call ShowAxDecimal
	cmp [score],30
	jae AddLevel
	jmp @@end
AddLevel:
	mov [Add2Cars],1
@@end:
	
	pop ax
	ret
endp AddPointsToPlayer
	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: CheckIf_Chicken_RanOver
;
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
; check if cars(1,2,3) inside the chicken squre or if chicken touched water
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
saveWidth equ [word bp+4]
 proc CheckIf_Chicken_RanOver
	push bp
	mov bp,sp
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[orangeCar_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide
	jmp @@checkCar2
	
@@CheckSecondSide:

;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords
	jmp @@checkCar2
	
	
@@CheckYCords:
	mov ax, [Chicken_y]
	cmp [orangeCar_y], ax
	jae @@CheckOtherSide
	jmp @@checkCar2
	
	
@@CheckOtherSide:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
	
;bx has value of bottom Y for small square
	mov bx, [orangeCar_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@CaughtStop
	jmp @@checkCar2
	
	;check car number 2
	;//////////////////////////////////////
	;/////////////////////////////////////
@@checkCar2:
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[orangeCar2_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide2
	jmp @@checkCar3
@@CheckSecondSide2:
	;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords2
	jmp @@checkCar3
	
	
@@CheckYCords2:
	mov ax, [Chicken_y]
	cmp [orangeCar2_y], ax
	jae @@CheckOtherSide2
	jmp @@checkCar3
	
	
@@CheckOtherSide2:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
	
;bx has value of bottom Y for small square
	mov bx, [orangeCar2_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@CaughtStop
	jmp @@checkCar3

	;check car number 3
	;//////////////////////////////////////
	;/////////////////////////////////////
@@checkCar3:
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[orangeCar3_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide3
	jmp @@checkMiddleY
		
@@CaughtStop:
	jmp @@Caught
@@CheckSecondSide3:

;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords3
	jmp @@checkMiddleY

@@CheckYCords3:
	mov ax, [Chicken_y]
	cmp [orangeCar3_y], ax
	jae @@CheckOtherSide3
	jmp @@checkMiddleY
	
	
@@CheckOtherSide3:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
;bx has value of bottom Y for small square
	mov bx, [orangeCar3_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@caughtFirst
	jmp @@checkMiddleY
@@checkMiddleY:

	mov ax,[orangeCar_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@checkMiddleY2
	
	mov ax,[orangeCar_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	jmp loopCheckIfMiddleInsidemiddle
@@caughtFirst:
	jmp @@Caught
loopCheckIfMiddleInsidemiddle:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna loopCheckIfMiddleInsidemiddle
	;;;;;;;;;;;;;;;;;;;;;;;
@@checkMiddleY2:	
	mov ax,[orangeCar2_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@checkMiddleY3
	
	mov ax,[orangeCar2_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	
loopCheckIfMiddleInsidemiddle2:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna loopCheckIfMiddleInsidemiddle2
	;;;;;;;;;;;;;;;
@@checkMiddleY3:	
	mov ax,[orangeCar3_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@checkIfChickenTouchedWater
	
	mov ax,[orangeCar3_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	
loopCheckIfMiddleInsidemiddle3:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna loopCheckIfMiddleInsidemiddle3
	
@@checkIfChickenTouchedWater:
;check if chicken touched WATER
	mov cx,[Chicken_x]
	mov dx,[Chicken_y]
	mov saveWidth,cx
	add saveWidth,chicken_WIDTH
@@waterLoop:

	mov bh,0h
	mov ah,0dh
	int 10h 
	cmp al,254d
	je @@Caught
	inc cx
	cmp cx,saveWidth
	ja @@exit
	jmp @@waterLoop
	
@@Caught:
	mov [endThisGame],1
@@exit:
	pop bp
	ret 2
endp CheckIf_Chicken_RanOver




	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: CheckIf_Chicken_RanOver
;
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
; check if cars(1,2,3) inside the chicken squre 
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
saveWidth2 equ [word bp+4]
 proc CheckIf_Chicken_RanOverBy_BlueCar
	push bp
	mov bp,sp
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[blueCar_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide
	jmp @@checkCar2
	
@@CheckSecondSide:

;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords
	jmp @@checkCar2
	
	
@@CheckYCords:
	mov ax, [Chicken_y]
	cmp [blueCar_y], ax
	jae @@CheckOtherSide
	jmp @@checkCar2
	
	
@@CheckOtherSide:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
	
;bx has value of bottom Y for small square
	mov bx, [blueCar_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@CaughtStop
	jmp @@checkCar2
	
	;check car number 2
	;//////////////////////////////////////
	;/////////////////////////////////////
@@checkCar2:
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[blueCar2_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide2
	jmp @@checkCar3
@@CheckSecondSide2:
	;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords2
	jmp @@checkCar3
	
	
@@CheckYCords2:
	mov ax, [Chicken_y]
	cmp [blueCar2_y], ax
	jae @@CheckOtherSide2
	jmp @@checkCar3
	
	
@@CheckOtherSide2:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
	
;bx has value of bottom Y for small square
	mov bx, [blueCar2_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@CaughtStop
	jmp @@checkCar3

	;check car number 3
	;//////////////////////////////////////
	;/////////////////////////////////////
@@checkCar3:
	;Checks left side if in the big square
	mov ax, [Chicken_x]
	mov dx,[blueCar3_x]
	add dx,[orangeCar_WIDTH]
	cmp dx, ax
	jae @@CheckSecondSide3
	jmp @@checkMiddleY
		
@@CaughtStop:
	jmp @@Caught
@@CheckSecondSide3:

;Right side X of big square
	add ax, chicken_WIDTH
	
;Right side X of small square
	cmp dx,ax
	jbe @@CheckYCords3
	jmp @@checkMiddleY

@@CheckYCords3:
	mov ax, [Chicken_y]
	cmp [blueCar3_y], ax
	jae @@CheckOtherSide3
	jmp @@checkMiddleY
	
	
@@CheckOtherSide3:

;ax has value of bottom Y for big square
	add ax, chicken_HEIGHT
;bx has value of bottom Y for small square
	mov bx, [blueCar3_y]
	add bx, orangeCar_HEIGHT
	
	cmp bx, ax
	jbe @@caughtFirst
	jmp @@checkMiddleY
@@checkMiddleY:

	mov ax,[blueCar_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@checkMiddleY2
	
	mov ax,[blueCar_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	jmp @@loopCheckIfMiddleInsidemiddle
@@caughtFirst:
	jmp @@Caught
@@loopCheckIfMiddleInsidemiddle:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna @@loopCheckIfMiddleInsidemiddle
	;;;;;;;;;;;;;;;;;;;;;;;
@@checkMiddleY2:	
	mov ax,[blueCar2_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@checkMiddleY3
	
	mov ax,[blueCar2_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	
@@loopCheckIfMiddleInsidemiddle2:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna @@loopCheckIfMiddleInsidemiddle2
	;;;;;;;;;;;;;;;
@@checkMiddleY3:	
	mov ax,[blueCar3_x]
	add ax, orangeCar_WIDTH
	mov bx,[Chicken_x]
	cmp bx,ax
	jne @@exit
	
	mov ax,[blueCar3_y]
	add ax,[middleCar]
	mov dx,[Chicken_y]
	mov bx,dx
	add bx,chicken_HEIGHT
	
@@loopCheckIfMiddleInsidemiddle3:
	cmp ax,dx
	je @@Caught
	inc dx
	cmp dx,bx
	jna @@loopCheckIfMiddleInsidemiddle3
	jmp @@exit
@@Caught:
	mov [endThisGame],1
@@exit:
	pop bp
	ret 2
endp CheckIf_Chicken_RanOverBy_BlueCar

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: MoveChicken
;
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
;According to the direction written in the Direction variable, the chicken will move the X, Y 
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc MoveChicken
	push ax
	push dx
	
	mov al,[speed]
	xor ah,ah
	
	
@@start:
	
	
	cmp [direction],1
	je @@Right
	cmp [direction],2
	je @@Down
	cmp [direction],0
	je @@Up
	cmp [direction],3
	je @@Left
	jmp @@checkChickenScreen
	
@@Left:
	mov [IfChickenMoved],0
	sub [Chicken_x],ax
	mov [direction],5
	jmp @@checkChickenScreen
	;if chicken got to the edges it returns to the middle 
@@Right:
	mov [IfChickenMoved],0
	add [Chicken_x],ax
	mov [direction],5
	jmp @@checkChickenScreen
@@Up:
	mov [IfChickenMoved],0
	sub [Chicken_y],ax
	mov [direction],5
	jmp @@checkChickenScreen
@@Down:
	mov [IfChickenMoved],0
	add [Chicken_y],ax
	mov [direction],5	
	jmp @@checkChickenScreen
	
@@checkChickenScreen:
	cmp [Chicken_x],1
	jnbe @@Continue1
	mov [Chicken_x],2
@@Continue1:
	cmp [Chicken_x],305
	jnae @@Continue2
	mov [Chicken_x],304
@@Continue2:
	cmp [Chicken_y],4
	ja @@Continue3
	;if chicken got to top, change the raft place and reset this data:
	mov [playerGotToTop],0
	call BrownRaft
	call drawTrees
	mov [playerGotToTop],1
	mov [hasScoredY1], 0   		; Reset flag for Y1                  	    	
	mov [hasScoredY2], 0    	    	
	mov [hasScoredY3], 0
	mov [Chicken_y],170
	mov [Chicken_x],170
@@Continue3:
	cmp [Chicken_y], 185
	jnae @@ret
	mov [Chicken_y],184
@@ret:
	push [Chicken_x]
	push [Chicken_y]
	push 16
	push 20
	push offset chicken
	push 1
	call DrawMatrixAt	
	pop dx
	pop ax
ret
endp MoveChicken

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: Delete3Cars
;
; Arguments:
;  stack - none
;
; Returns:
;  none
;
; Description:
;before the car's move we need to erase the cars
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc Delete3Cars
	;undraw car1
	push offset bmp_FILE_NAME_BlackCar1
	push [orangeCar_x]
	push [orangeCar_y]
	push 18
	push 17
	call RenderBmp
	;undraw car2
	push offset bmp_FILE_NAME_BlackCar2
	push [orangeCar2_x]
	push [orangeCar2_y];y of another car
	push 18
	push 17
	call RenderBmp
	;undraw car3
	push offset bmp_FILE_NAME_BlackCar3
	push [orangeCar3_x]
	push [orangeCar3_y];y of another car
	push 18
	push 17
	call RenderBmp
	
	ret
endp Delete3Cars
;delete the blue car before moving right
proc DeleteBlueCar1
	push offset bmp_FILE_NAME_BlackCar1
	push [blueCar_x]
	push [blueCar_y];y of another car
	push 18;blue car x
	push 17
	call RenderBmp
	ret
endp DeleteBlueCar1
;delete the blue car2 before moving right
proc DeleteBlueCar2
	push offset bmp_FILE_NAME_BlackCar2
	push [blueCar2_x]
	push [blueCar2_y];y of another car
	push 18;blue car x
	push 17
	call RenderBmp
	ret
endp DeleteBlueCar2
;delete the blue car3 before moving right
proc DeleteBlueCar3
	push offset bmp_FILE_NAME_BlackCar3
	push [blueCar3_x]
	push [blueCar3_y];y of another car
	push 18;blue car x
	push 17
	call RenderBmp
	ret
endp DeleteBlueCar3

;draw the blue car after moving right
proc DrawBlueCar1
	;draw  blue car1
	push offset bmp_FILE_NAME_BlueCar
	push [blueCar_x]
	push [blueCar_y];y of another car
	push 18
	push 17
	call RenderBmp
ret
endp DrawBlueCar1
;draw the blue car2 after moving right
proc DrawBlueCar2
	;draw  blue car2
	push offset bmp_FILE_NAME_BlueCar
	push [blueCar2_x]
	push [blueCar2_y];y of another car
	push 18
	push 17
	call RenderBmp
ret
endp DrawBlueCar2
;draw the blue3 car after moving right
proc DrawBlueCar3
	;draw  blue car3
	push offset bmp_FILE_NAME_BlueCar
	push [blueCar3_x]
	push [blueCar3_y];y of another car
	push 18
	push 17
	call RenderBmp
ret
endp DrawBlueCar3
;add speed to x value of car 1
proc MoveBlueCar1
	push ax
	mov ax,[BluecarsSpeed1]
	add [blueCar_x],ax
	
	cmp [blueCar_x],302
	jae @@changeX
	jmp @@end
	
@@changeX:

	mov [blueCar_x],0
@@end:
	pop ax
ret
endp MoveBlueCar1
;add speed to x value of car 2
proc MoveBlueCar2
	push ax
	mov ax,[BluecarsSpeed2]
	add [blueCar2_x],ax
	cmp [blueCar2_x],302
	jae @@changeX
	jmp @@end
@@changeX:
	mov [blueCar2_x],0
@@end:
	pop ax
ret
endp MoveBlueCar2
;add speed to x value of car 3
proc MoveBlueCar3
	push ax
	mov ax,[BluecarsSpeed3]
	add [blueCar3_x],ax
	cmp [blueCar3_x],302
	jae @@changeX
	jmp @@end
@@changeX:
	mov [blueCar3_x],0
@@end:
	pop ax
ret
endp MoveBlueCar3
;draw 3 orange car after we moved them
proc Draw3Cars
	push offset bmp_FileName_OrangeCar
	push [orangeCar_x]
	push [orangeCar_y]
	push 18
	push 17
	call RenderBmp
	
	push offset bmp_FileName_OrangeCar
	push [orangeCar2_x]
	push [orangeCar2_y];y of another car
	push 18
	push 17
	call RenderBmp
	
	push offset bmp_FileName_OrangeCar
	push [orangeCar3_x]
	push [orangeCar3_y];y of another car
	push 18
	push 17
	call RenderBmp

ret
endp Draw3Cars
;move all 3 orange cars right
proc MoveLeftCars
	push ax
	push dx
	push cx
	
	cmp [carMoveTick],tickMax
	jne @@ret
	
	mov [carMoveTick],0
	
	;move the speed to ax
	mov al,[carsSpeed1]
	xor ah,ah
	xor dh,dh
	xor ch,ch
	mov dl,[carsSpeed2]
	mov cl,[carsSpeed3]
	;move 3 cars right
	add [orangeCar_x],ax
	add [orangeCar2_x],dx
	add [orangeCar3_x],cx

@@CheckLimits:	
	cmp [orangeCar_x],302
	jae @@changeX
	jmp @@checkOtherCar
@@changeX:

	mov [orangeCar_x],0
@@checkOtherCar:
	cmp [orangeCar2_x],302
	jb @@checkThirdCar
	mov [orangeCar2_x],0
@@checkThirdCar:
	cmp [orangeCar3_x],302
	jb @@ret
	mov [orangeCar3_x],0
	
@@ret:

	pop cx
	pop dx
	pop ax
ret
endp 
;turn grafic mode on
proc GraphicMode
	push ax
	mov ax,13h
	int 10h
	pop ax
	ret
endp 
;draw 0 color pixel on the whole screen
proc ClearScreen
	push ax
	push bx
	push cx
	push dx
	push si
	push es
	
	mov cx, 320*200
	mov ax, 0A000h
	mov es, ax
	xor si, si
	xor bl,bl
@@loop:
	
	mov [es:si], bl
	inc si
	loop @@loop
	
	pop es
	pop si
	pop dx
	pop cx
	pop bx
	pop ax
	ret
endp ClearScreen

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: DrawHorizontalLine
;
; Arguments:
;  stack - (x, y, length, color)
;
; Returns:
;  none
;
; Description:
;  none
;
; Registers:
;  cx - loop
;  si - draw index
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
x     equ [word bp + 10]
y     equ [word bp + 8 ]
len   equ [word bp + 6 ]
color equ [word bp + 4 ]
proc DrawHorizontalLine
    push bp
    mov bp, sp

    push si
    push ax
    push bx
    push cx
    push dx

    push x
    push y
    call PosToOffset
    ; offset now in di
    mov ax, 0A000h
    mov es, ax

    mov cx, len
    @@draw_loop:
        mov ax, color
        mov [es:di], ax
        inc di
        loop @@draw_loop

@@ret:
    pop dx
    pop cx
    pop bx
    pop ax
    pop si

    pop bp
    ret 8

endp
proc RandomByCsWord
    push es
	push si
	push di
 
	
	mov ax, 40h
	mov	es, ax
	
	sub dx,bx  ; we will make rnd number between 0 to the delta between bx and dx
			   ; Now dx holds only the delta
	cmp dx,0
	jz @@ExitP
	
	push bx
	
	mov di, [word RndCurrentPos]
	call MakeMaskWord ; will put in si the right mask according the delta (bh) (example for 28 will put 31)
	
@@RandLoop: ;  generate random number 
	mov bx, [es:06ch] ; read timer counter
	
	mov ax, [word cs:di] ; read one word from memory (from semi random bytes at cs)
	xor ax, bx ; xor memory and counter
	
	; Now inc di in order to get a different number next time
	inc di
	inc di
	cmp di,(EndOfCsLbl - start - 2)
	jb @@Continue
	mov di, offset start
@@Continue:
	mov [word RndCurrentPos], di
	
	and ax, si ; filter result between 0 and si (the nask)
	
	cmp ax,dx    ;do again if  above the delta
	ja @@RandLoop
	pop bx
	add ax,bx  ; add the lower limit to the rnd num
		 
@@ExitP:
	
	pop di
	pop si
	pop es
	ret
endp RandomByCsWord
Proc MakeMask    
    push bx

	mov si,1
    
@@again:
	shr bh,1
	cmp bh,0
	jz @@EndProc
	
	shl si,1 ; add 1 to si at right
	inc si
	
	jmp @@again
	
@@EndProc:
    pop bx
	ret
endp  MakeMask


Proc MakeMaskWord    
    push dx
	
	mov si,1
    
@@again:
	shr dx,1
	cmp dx,0
	jz @@EndProc
	
	shl si,1 ; add 1 to si at right
	inc si
	
	jmp @@again
	
@@EndProc:
    pop dx
	ret
endp  MakeMaskWord
proc RandomByCs
    push es
	push si
	push di
	
	mov ax, 40h
	mov	es, ax
	
	sub bh,bl  ; we will make rnd number between 0 to the delta between bl and bh
			   ; Now bh holds only the delta
	cmp bh,0
	jz @@ExitP
 
	mov di, [word RndCurrentPos]
	call MakeMask ; will put in si the right mask according the delta (bh) (example for 28 will put 31)
	
RandLoop: ;  generate random number 
	mov ax, [es:06ch] ; read timer counter
	mov ah, [byte cs:di] ; read one byte from memory (from semi random byte at cs)
	xor al, ah ; xor memory and counter
	
	; Now inc di in order to get a different number next time
	inc di
	cmp di,(EndOfCsLbl - start - 1)
	jb @@Continue
	mov di, offset start
@@Continue:
	mov [word RndCurrentPos], di
	
	and ax, si ; filter result between 0 and si (the nask)
	cmp al,bh    ;do again if  above the delta
	ja RandLoop
	
	add al,bl  ; add the lower limit to the rnd num
		 
@@ExitP:	
	pop di
	pop si
	pop es
	ret
endp RandomByCs


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: PosToOffset
;
; Arguments:
;  stack - (x, y)
;
; Returns:
;  di - offset
;
; Description:
;  returns offset of given X and Y values
;  GAME_w * (y - 1) + x
;
; Registers:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
x      equ [word bp + 6]
y      equ [word bp + 4]
proc PosToOffset
    push bp
    mov bp, sp

    push ax
    push bx
    push cx
    push dx

    mov cx, y
    dec cx
    mov ax, GAME_w
    mul cx
    add ax, x

    mov di, ax

@@ret:
    pop dx
    pop cx
    pop bx
    pop ax

    pop bp
    ret 4

endp


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: RenderBmp
;
; Arguments:
;  stack - (filename asciiz offset, x, y, w, h)
;
; Returns:
;  none
;
; Description:
;  renders bmp on screen at given coordinates
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
filename equ [word bp + 12]
x        equ [word bp + 10]
y        equ [word bp + 8 ]
w        equ [word bp + 6 ]
h        equ [word bp + 4 ]
proc RenderBmp
    push bp
    mov bp, sp

    push ax
    push bx
    push cx
    push dx

    mov bx, x
    mov [BMP_x], bx
    mov bx, y
    mov [BMP_y], bx
    mov bx, w
    mov [BMP_w], bx
    mov bx, h
    mov [BMP_h], bx

    mov dx, filename
    call OpenShowBmp
    cmp [BMP_error_file], 1
    jne @@ret 
    jmp @@exit_error

    @@exit_error:
	
	mov ax, 2
	int 10h
    mov dx, offset BMP_file_error_message
	mov ah, 9
	int 21h

    @@exit:
        call ExitGame

    @@ret:
        pop dx
        pop cx
        pop bx
        pop ax

        pop bp
        ret 10

endp
;out from grafic mode and the main game
proc ExitGame
    mov ah, 1
    int 21h

    mov ax, 2
    int 10h

    mov ax, 4C00h
    int 21h

    @@ret:

        ret

endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: ShowAxDecimal
;
; Arguments:
;  stack -ax
;
; Returns:
;  none
;
; Description:
; print the decimal value that was in ax 
;
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc ShowAxDecimal
    push ax
    push bx
    push cx
    push dx

    test ax, 08000h
    jz @@positive_ax

    push ax

    mov dl, '-'
    mov ah, 2
    int 21h

    pop ax

    neg ax

    @@positive_ax:
        mov cx, 0
        mov bx, 10

    @@put_mode_to_stack:
        xor dx, dx
        div bx
        add dl, 30h
        push dx
        inc cx
        cmp ax, 9
        jg @@put_mode_to_stack

        cmp ax, 0
        jz @@pop_next
        add al, 30h
        mov dl, al
        mov ah, 2h
        int 21h

    @@pop_next: 
        pop ax
        mov dl, al
        mov ah, 2h
        int 21h
    loop @@pop_next

    

@@ret:
    pop dx
    pop cx
    pop bx
    pop ax

    ret

endp
proc OpenShowBmp near
    call OpenBmpFile
    cmp [BMP_error_file], 1
    je @@ret

    call ReadBmpHeader
    call ReadBmpPalette
    call CopyBmpPalette
    call ShowBmp
    call CloseBmpFile

    @@ret:
	ret

endp OpenShowBmp

proc OpenBmpFile near
    mov ah, 3Dh
    xor al, al
    int 21h
    jc @@error
    mov [BMP_handle], ax
    jmp @@ret

    @@error:
	mov [BMP_error_file], 1

    @@ret:
	ret

endp OpenBmpFile



proc CloseBmpFile near
    mov ah, 3Eh
    mov bx, [BMP_handle]
    int 21h

    @@ret:
	ret

endp CloseBmpFile

proc ReadBmpHeader near
    push cx
    push dx

    mov ah, 3fh
    mov bx, [BMP_handle]
    mov cx, 54
    mov dx, offset BMP_header
    int 21h

    @@ret:
        pop dx
        pop cx
        ret

endp ReadBmpHeader

proc ReadBmpPalette near
    push cx
    push dx

    mov ah, 3fh
    mov cx, 400h
    mov dx, offset BMP_palette
    int 21h

    @@ret:
        pop dx
        pop cx
	ret

endp ReadBmpPalette

proc CopyBmpPalette near
    push cx
    push dx

    mov si, offset BMP_palette
    mov cx, 256
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx

    @@next_color:
        mov al, [si+2]
        shr al, 2
        out dx, al
        mov al, [si+1]
        shr al, 2
        out dx, al
        mov al, [si]
        shr al, 2
        out dx, al
        add si, 4
    loop @@next_color

    @@ret:
        pop dx
        pop cx
        ret

endp CopyBmpPalette

proc ShowBmp
    push cx

    mov ax, 0A000h
    mov es, ax

    mov cx, [BMP_h]

    mov ax, [BMP_w]
    xor dx, dx
    mov si, 4
    div si
    cmp dx, 0
    mov bp, 0
    jz @@row_ok
    mov bp, 4
    sub bp, dx

@@row_ok:
    mov dx, [BMP_x]

@@next_line:
    push cx
    push dx

    mov di, cx
    add di, [BMP_y]

    mov cx, di
    shl cx, 6
    shl di, 8
    add di, cx
    add di, dx

    mov ah, 3fh
    mov cx, [BMP_w]
    add cx, bp
    mov dx, offset BMP_screen_line
    int 21h

    cld
    mov cx, [BMP_w]
    mov si, offset BMP_screen_line
    rep movsb;מעתיק שורה מהזכרון של BMP לזכרון הגרפי.

    pop dx
    pop cx

    loop @@next_line

@@ret:
    pop cx
    ret

endp


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Procedure: SeaAndSideWalk
;
; Arguments:
;  stack -
;
; Returns:
;  none
;
; Description:
; print the range of the road, the green side walk and the water
;	and use the Procedure DrawHorizontalLine.
; Register usage:
;  none
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
proc SeaAndSideWalk
	push cx
	call AddPointsToPlayer
	
	mov cx,52
loopSea1:
	push 0;x
	push cx;y
	push 320;length
	push 254d;color
	call DrawHorizontalLine
	inc cx
	cmp cx,70
	je @@conti
	jb loopSea1
	
@@conti:
	mov cx,70
loopSideWalkTop:
	push 0
	push cx
	push 320
	push GREEN
	call DrawHorizontalLine
	inc cx
	cmp cx,87
	je @@conti2
	jb loopSideWalkTop
	
@@conti2:
	mov cx,125
loopSea2:
	push 0
	push cx
	push 320
	push 254d;the color of the water
	call DrawHorizontalLine
	inc cx
	cmp cx,143
	je @@sidewalk
	jb loopSea2
@@sidewalk:
	mov cx,15
loopGreen1:
	push 0
	push cx
	push 320
	push GREEN
	call DrawHorizontalLine
	inc cx
	cmp cx,29
	je fillgreen
	jb loopGreen1
	
fillgreen:
	mov cx,0
loopGreen2:
	push 40
	push cx
	push 280
	push GREEN
	call DrawHorizontalLine
	inc cx
	cmp cx,15
	je @@sidewalk2
	jb loopGreen2
@@sidewalk2:
	mov cx,108
	loopGreen3:
	push 0
	push cx
	push 320
	push GREEN
	call DrawHorizontalLine
	inc cx
	cmp cx,125
	je @@sidewalk3
	jb loopGreen3
@@sidewalk3:
	mov cx,165
loopGreen4:
	push 0
	push cx
	push 320
	push GREEN
	call DrawHorizontalLine
	inc cx
	cmp cx,200
	je @@drawBlackRoad
	jb loopGreen4
@@drawBlackRoad:
;;draw the black of the road
	mov cx,144
loopBG:
	push 0
	push cx
	push 320
	push BG
	call DrawHorizontalLine
	inc cx
	cmp cx,164
	je @@drawBlackRoad2
	jb loopBG
@@drawBlackRoad2:
		mov cx,30
loopBG2:
	push 0
	push cx
	push 320
	push BG
	call DrawHorizontalLine
	inc cx
	cmp cx,51
	je @@drawBlackRoad3
	jb loopBG2
	
@@drawBlackRoad3:
	mov cx,87
loopBG3:
	push 0
	push cx
	push 320
	push BG
	call DrawHorizontalLine
	inc cx
	cmp cx,107
	je @@end
	jb loopBG3	
	
	
@@end:
	pop cx
	ret 
endp SeaAndSideWalk
EndOfCsLbl:
END start


