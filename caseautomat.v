always @(state, a, b, t) begin  
    nextstate = state;        

    case (state)               
    
        WARTEN:               
            if (t)              
                nextstate = TUERAUF;  
            else if (~t & (a > b))  
                nextstate = KUEHLEN;  

        KUEHLEN:                
            if (t)              
                nextstate = TUERAUF;  
            else if (~t & (a < b))  
                nextstate = WARTEN;    

        TUERAUF:               
            if (~t & (a > b))   
                nextstate = KUEHLEN; 
            else if (~t & (a <= b))  
                nextstate = WARTEN;  

    endcase                    
end                             