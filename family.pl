male(kimeu). male(mutevu). male(alex). male(urbanus). male(dennis). 
male(boniface). male(christopher). male(dan). male(mutuku). male(musyoka). male(kioko).

female(ruth). female(esther). female(teresia). female(annastacia). 
female(elizabeth). female(syombua). female(mwende).

parent(kimeu, teresia).      parent(ruth, teresia).      

parent(mutevu, alex).        parent(esther, alex).       
parent(mutevu, urbanus).     parent(esther, urbanus).    
parent(mutevu, dennis).      parent(esther, dennis).     
parent(mutevu, annastacia).  parent(esther, annastacia). 
parent(mutevu, elizabeth).   parent(esther, elizabeth).  

parent(alex, boniface).      parent(teresia, boniface).    
parent(alex, christopher).   parent(teresia, christopher). 
parent(alex, dan).           parent(teresia, dan).         

parent(urbanus, mutuku).     parent(syombua, mutuku).    
parent(urbanus, mwende).     parent(syombua, mwende).    
parent(musyoka, kioko).      parent(annastacia, kioko).  

grandparent(GP, GC) :- 
    parent(GP, P), 
    parent(P, GC).

grandchild(GC, GP) :- 
    grandparent(GP, GC).

sibling(X, Y) :- 
    parent(P, X), 
    parent(P, Y), 
    X \= Y.

uncle(Uncle, Individual) :- 
    parent(P, Individual), 
    sibling(Uncle, P), 
    male(Uncle).

aunt(Aunt, Individual) :- 
    parent(P, Individual), 
    sibling(Aunt, P), 
    female(Aunt).

cousin(C1, C2) :- 
    grandparent(GP, C1), 
    grandparent(GP, C2), 
    parent(P1, C1), 
    parent(P2, C2), 
    P1 \= P2.