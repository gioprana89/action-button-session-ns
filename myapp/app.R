

#library(webr)


#library(plyr)
library(readxl)
#library(openxlsx)
#library(data.table)
library(shiny)
#library(shinyAce)
#source("chooser.R")

#library(lavaan)

#library(mnormt)
#library(curl)
#library(plspm)
library(shinycssloaders)
library(shiny)


library(DT)
library(data.table)

#library(leaflet)
#library(sf)


########################################
########UI (User Interface)#############
########################################

modul_peta_ui <- function(id) {
  
  
  
  ns <- NS(id)
  
  fluidPage(
  
    
    
    h3("TRIK-TRIK R-SHINY: actionButton & session$ns",
       style="color:red; text-align:center"),
    
    br(),
    br(),
    br(),
    
    
    
    
    
    
    actionButton(ns("Tekan"),"Tekan"),
    
    
    
    
    uiOutput(ns("judul1")),
    uiOutput(ns("bilangan_acak1")),
    
    
    
    uiOutput(ns("judul2")),
    uiOutput(ns("bilangan_acak2")),
    
    
    
    
    
    
    
    
    
    
    
    
    
    br()
    
  ) #Akhir Fluidpage
  
  
} #Akhir dari modul_peta_ui

#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui











































































########################################
################Server##################
########################################



modul_peta_server <- function(input, output, session) {
  
  
  
  
  
  
  ##################
  
  
  observeEvent(input$Tekan, {
    
    
    
    
    
    output$judul1 <- renderUI({
      
      
      
      h2("Tabel Bilangan Acak ke-1", style="
    font-family: 'cursive';
    color: 	#FF8C00;
    font-size:30px;
    font-weight: bold; 
    text-align:center
    
    ")
      
      
    })
    
    
    
    output$bilangan_acak1 <- renderUI({
      
      shinycssloaders::withSpinner(DT::DTOutput(session$ns("data_bilangan_acak1")), color="#0dc5c1")
      
    })
    
    
    
    
    
    output$data_bilangan_acak1 <- DT::renderDataTable({
      
      number <- rnorm(n = 10, mean = 0, sd = 1)
      
      number <- data.frame(number)
      
      print(number)
      
      
      
    })
    
    
    
    
    output$judul2 <- renderUI({
      
      
      
      h2("Tabel Bilangan Acak ke-2", style="
    font-family: 'cursive';
    color: 	#FF8C00;
    font-size:30px;
    font-weight: bold; 
    text-align:center
    
    ")
      
      
    })
    
    
    
    output$bilangan_acak2 <- renderUI({
      
      shinycssloaders::withSpinner(DT::DTOutput(session$ns("data_bilangan_acak2")), color="#0dc5c1")
      
    })
    
    
    
    
    
    
  }) #Akhir dari observeEvent
  
  
  
  
  
  
  
  
  
  
  
  
  output$data_bilangan_acak2 <- DT::renderDataTable({
    
    number <- rnorm(n = 10, mean = 10, sd = 10)
    
    number <- data.frame(number)
    
    print(number)
    
    
    
  })
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
} #akhir dari modul_peta_server

#akhir dari modul_peta_server
#akhir dari modul_peta_server
#akhir dari modul_peta_server

















































































ui <- fluidPage(
  
  
  #includeHTML("intro_home.html"),
  
  
  uiOutput("modul_peta"),
  
  
  br()
  
) #Akhir dari UI











server <- function(input, output) {
  
  
  
  
  
  output$modul_peta <- renderUI({
    
    
    
    #source("module//modul_peta.R")
    callModule(module = modul_peta_server, id = "modul_peta")
    modul_peta_ui(id = "modul_peta")
    
    
    
  })
  
  
  
  
  
  
  
  
  
  
  
} #Akhir dari server










shinyApp(ui, server)














