0          FORM LT=proto|DF=MP09RP|HC=210.0|VC=297.0|FN=PP60MEOL|RS=2|          
 VM=297.0|VO=.0|CH=CUSTOMER|FM=P|LS=5.0|NR=2|SUM=S9(13)V9(4)|                   
 SUM2=S9(13)V9(4)|SUM3=S9(13)V9(4)|CP=100|FI=HF00|                              
1CUSTOMER  COMM LT='*************************************************'|         
1CUSTOMER  COMM LT='*                                               *'|         
1CUSTOMER  COMM LT='* MODULE NAME  :  PP60ICT - CCB/BOCB - P6       *'|         
1CUSTOMER  COMM LT='* DESCRIPTION  :  SERVIÇOS ICT                 *'|         
1CUSTOMER  COMM LT='*                 Natureza FX01400              *'|         
1CUSTOMER  COMM LT='*                                               *'|         
1CUSTOMER  COMM LT='*************************************************'|         
1CUSTOMER  STRC SN=CUSTOMER|CH=PP60ICT|                                         
1PP60ICT   STRC SN=PP60ICT|RS=2|CH=ICT125A|                                     
 HD=N|HD2=Y|FT=N|FT2=Y|IN=ICTI|ME=ICTM|                                         
1PP60ICT   CALC DN=CAB-ICT-CONT|                                                
 EX='CAB-ICT-CONT OF WORK-AREA = 1'|PC=9(5)|                                    
1PP60ICT   CALC EX='TOTAL-ICT OF WORK-AREA = 0'|                                
1PP60ICT   CALC EX='VALOR-ICT-M OF WORK-AREA = 0'|                              
1ICT125A   STRC SN=ICT125A|CH=ICT125B|                                          
 HD=N|HD2=Y|FT=N|FT2=Y|                                                         
1ICT125B   STRC DN=PRODSERV-CODE|SN=ICT125B|CH=ICT125C|                         
1ICT125C   STRC DN=DATA-MES-ANO|SN=ICT125C|CH=ICT1251|                          
1ICT1251   INCL LT='FX01400'|INC=IFSICT|                                         
 EX='ICT1251'|EX1='"FX01400     "'|                                             
1ICT1251   STRC DN=TAX-SURCHG-RT|SN=ICT1251|                                    
W          PMDT WC=O|                                                           
4ICT1251  2DETL SN=ICT1251|RS=2|NL=4|PB=Y|SF=TAXABLE-AMT|                       
 SF2=TAX-AMOUNT|SF3=PRODUCT-SVC-QTY|TY=1251|                                    
4ICT1251  2DETF RS=2|NL=1|FI=HF00|                                              
W          PMHF WC=O|                                                           
2ICT125A  2HEAD SN=ICT125A|RS=2|NL=4|                                           
2PP60ICT  2HEAD SN=PP60ICT|RS=2|NL=4|                                           
3ICT125A  2FOOT SN=ICT125A|RS=2|NL=4|PB=Y|                                      
3PP60ICT  2FOOT SN=PP60ICT|RS=2|NL=4|PB=Y|                                      
W         2PGTP PG=1|                                                           
2ICT125A  2INCL LT='Serviços ICT'|INC=ITITULON|                                 
 EX='ICT125A'|EX1='S1BARRA2'|EX2='8100'|EX3='CAB-ICT-CONT'|                     
2ICT125A  2PHRS LT='Para apoio ao serviços ICT ligue 800 300 500...'|            
 HC=HCTITU2|VI=4.5|FN=MP08RP|BPC=8000|                                          
2ICT125A  2CALC EX='CAB-ICT-CONT OF WORK-AREA = '|                              
 EX1='CAB-ICT-CONT OF WORK-AREA + 1'|                                           
2ICT125A  2INCL LT='Mensalidades'|INC=ITITULOH|                                 
 EX='ICT125A'|EX1='S1BARRA2'|EX2='6360'|                                        
2PP60ICT  2INCL LT='Inicialización de variaveis para IVA'|                      
 INC=TAXINI|EX='PP60ICT'|                                                       
4ICT1251  2INCL LT='INCLUDE CALCULA VALOR'|INC=INCCALVL|                        
 EX='ICT1251'|EX1='VALOR-SOMA'|EX2='TAXABLE-AMT'|                               
 EX3='TAX-AMOUNT'|EX4='ICT1251'|                                                
4ICT1251  2INCL LT='INCLUDE CALCULA ARRED'|INC=INCARRED|                        
 EX='ICT1251'|EX1='VALOR-SOMA'|EX2='WORK-AREA'|                                 
 EX3='VALOR-ARRED'|                                                             
4ICT1251  2IF   CD='PS-SDESC-CODE OF ICT1251 = 0'|                              
4ICT1251  2INCL LT='INCLUDE LINHA'|INC=ILISQSDD|                                
 EX='ICT1251'|EX1='ATN=PS-ACT-PHR-CODE'|                                        
 EX2='0'|EX3=' '|EX4='ML'|EX5='VALOR-ARRED'|                                    
 EX6='ATN=TAX-SURCHG-RT'|EX7='QN=ICT1251'|                                      
 EX8='0'|EX9='VALOR-ICT-M'|                                                     
4ICT1251  2ELSE WC=Y|                                                           
4ICT1251  2IF   CD='PS-QTY-PRPS-CD OF ICT1251 = "9"'|                           
4ICT1251  2INCL LT='INCLUDE LINHA'|INC=ILINED1D|                                
 EX='ICT1251'|EX1='GS=S'|                                                       
 EX2='DN=PS-EVNT-STRT-DT'|EX3=' '|EX4='ML'|EX5='VALOR-ARRED'|                   
 EX6='ATN=TAX-SURCHG-RT'|EX7='QN=ICT1251'|                                      
 EX8='PRODUCT-SVC-QTY'|EX9='VALOR-ICT-M'|                                       
4ICT1251  2ELSE WC=Y|                                                           
4ICT1251  2IF   CD='PS-QTY-PRPS-CD OF ICT1251 = "5" OR "6"'|                    
4ICT1251  2INCL LT='INCLUDE LINHA'|INC=ILINED2D|                                
 EX='ICT1251'|EX1='GS=S'|                                                       
 EX2='DN=PS-EVNT-STRT-DT'|EX3='DN=PS-EVENT-END-DT'|EX4='FM=ML'|                 
 EX5='VALOR-ARRED'|EX6='ATN=TAX-SURCHG-RT'|EX7='QN=ICT1251'|                    
 EX8='PRODUCT-SVC-QTY'|EX9='VALOR-ICT-M'|                                       
4ICT1251  2ELSE WC=Y|                                                           
4ICT1251  2INCL LT='INCLUDE LINHA'|INC=ILINED1D|                                
 EX='ICT1251'|EX1='GS=S'|                                                       
 EX2='DN=PS-EVNT-STRT-DT'|EX3=' '|EX4='WC'|EX5='VALOR-ARRED'|                   
 EX6='ATN=TAX-SURCHG-RT'|EX7='QN=ICT1251'|                                      
 EX8='PRODUCT-SVC-QTY'|EX9='VALOR-ICT-M'|                                       
4ICT1251  2ENDF WC=Y|                                                           
4ICT1251  2ENDF WC=Y|                                                           
4ICT1251  2ENDF WC=Y|                                                           
4ICT1251  2IF   CD='TAX-SURCHG-RT OF ICT1251= 99999'|                           
4ICT1251  2CALC EX='NAOSUJEITO OF WORK-AREA = 1'|                               
4ICT1251  2ENDF WC=Y|                                                           
4ICT1251  2IF   CD='TAX-SURCHG-RT OF ICT1251= 0'|                               
4ICT1251  2CALC EX='ISENTOFLG OF WORK-AREA = 1'|                                
4ICT1251  2ENDF WC=Y|                                                           
3ICT125A  2INCL LT='Total Mensalidades'|INC=INCTOTAL|                           
 EX='ICT125A'|EX1='6361'|EX2='VALOR-ICT-M'|EX3='WORK-AREA'|                     
3ICT125A  2CALC EX='TOTAL-ICT OF WORK-AREA = '|                                
 EX1='TOTAL-ICT OF WORK-AREA + VALOR-ICT-M OF WORK-AREA'|                       
3ICT125A  2CALC EX='CAB-ICT-CONT OF WORK-AREA = 1'|                             
3PP60ICT  2CALC EX='V-CROSS-FOOT-R-90 OF WORK-AREA = '|                         
 EX1='V-CROSS-FOOT-R-90 OF WORK-AREA + '|                                       
 EX2='TOTAL-ICT OF WORK-AREA'|                                                  
3PP60ICT  2INCL LT='Total Serviços ICT'|INC=INCTOTA1|                           
 EX='PP60ICT'|EX1='8101'|EX2='TOTAL-ICT'|EX3='WORK-AREA'|                       
 EX4='RE=90'|                                                                   
3PP60ICT  2INCL INC=INCMENTX|EX='PP60ICT'|                                      
3PP60ICT  2INCL LT='INICIALIZA IVA'|INC=TAXINI3|EX='PP60ICT'|
