# User interface
library(shiny)
library(leaflet)

ui <- fluidPage(
  titlePanel("leaflet.minicharts-ի ցուցադրություն"),
  p("Այս հավելվածն օգտագործում է «leaflet.minicharts» փաթեթում ներառված «eco2mix» տվյալների աղյուսակը,",
    "որը պարունակում է Ֆրանսիայի շրջանների ամսական էլեկտրաէներգիայի արտադրությունը 2013-ից 2017 թվականներին։"),

  sidebarLayout(

    sidebarPanel(
      selectInput("prods", "Ընտրել արտադրության տեսակները", choices = prodCols, multiple = TRUE),
      selectInput(
        "type",
        "Գրաֆիկի տեսակը",
        choices = c(
          "Սյունակային" = "bar",
          "Շրջանաձև" = "pie",
          "Բևեռային (մակերես)" = "polar-area",
          "Բևեռային (շառավիղ)" = "polar-radius"
        )
      ),
      checkboxInput("labels", "Ցուցադրել արժեքները")
    ),

    mainPanel(
      leafletOutput("map")
    )

  )
)
