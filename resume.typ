#import "layout.typ": *

#let margin = 26pt
#let font-size = 8pt
#let text-color = rgb("#3f454d")


#set page(margin: margin)

// Fix for https://github.com/typst/typst/discussions/2919
#show heading.where(level: 1): set text(size: font-size)
#show heading.where(level: 2): set text(size: font-size)
#show heading.where(level: 3): set text(size: font-size)

#show heading.where(level: 1): set text(weight: "light")
#set text(size: font-size, fill: text-color)
#set block(above: 10pt, below: 8pt, spacing: 10pt)

#grid(
  columns: (1fr, margin, 2fr),
  // Aside.
  {
    {
      {
        show heading: set block(above: 0pt, below: 0pt)
        show heading: set text(size: 12pt, weight: "regular", fill: text-color)
        heading(level: 2, "Daniel Roulin")
      }
      {
        show heading: set block(above: 3pt, below: 0pt)
        show heading: set text(size: 26pt, weight: "regular", fill: text-color)

        heading(level: 1, "Roulin")
      }
      {
        show heading: set block(above: 10pt, below: 0pt)
        show heading: set text(weight: "light")
        heading(level: 3, "Third year Microengineering student at EPFL")
      }

      set block(radius: 100%, clip: true, above: 3em)
      set align(center)
      set image(width: 75%)
      image("images/portrait.jpg")
    }
    section(
      "Contact",
      {
        set image(width: 8pt)
        contact-entry(
          github-icon,
          link("https://github.com/daniel-roulin-epfl/", "daniel-roulin-epfl"),
          right: smallcaps("Professional"),
        )
        line(stroke: 0.1pt, length: 100%)
        contact-entry(
          github-icon,
          link("https://github.com/daniel-roulin/", "daniel-roulin"),
          right: smallcaps("Private"),
        )
        line(stroke: 0.1pt, length: 100%)
        contact-entry(
          phone-icon,
          link("tel:+1 (438) 939 9352", "+1 (438) 939 9352"),
        )
        line(stroke: 0.1pt, length: 100%)
        contact-entry(
          email-icon,
          link("mailto:daniel.roulin@epfl.ch", "daniel.roulin@epfl.ch"),
        )
      },
    )

    section(
      "Languages",
      {
        language-entry("French", "Native")
        language-entry("English", "Fluent")
        language-entry("German", "Intermediate")
      },
    )

    section(
      "Technologies",
      {
        language-entry("Python", "Fluent")
        language-entry("Lua", "Fluent")
        language-entry("C++", "Intermediate")
        language-entry("C#", "Intermediate")
        language-entry("Javascript & Typescript", "Intermediate")
        language-entry("SQL", "Intermediate")
        language-entry("Assembly", "Intermediate")
      },
    )

    section(
      "Main public contributions",
      {
        github-link("LadybirdBrowser/ladybird")
        github-link("oblyk/oblyk-app")
        github-link("raspberrypi/documentation")
      },
    )

    section(
      "Current projects",
      [
        - *Polywatch*, an app to pull all of the publicly available information of the EPFL in one place, and make it searchable.
        - *LLay*, a Codea UI layout library, to unify the UI of all of my projects and contribute to the Codea community.
        - *LightHub*, a music-reactive lighting controller built for home parties. It analyzes audio and sends synchronized effects to LED strips driven by ESP32 module over Wi-Fi.
      ],
    )
  },

  // Empty space.
  {},

  // Content.
  {
    section(
      "Education",
      grid(
        columns: 2,
        column-gutter: margin,
        education-entry(
          title: "Bachelor in Microengineering",
          institution: "EPFL, Switzerland",
          timeframe: "2023 - 2025",
          [Learned to be an engineer at at the crossroads of mechanics, electronics, material science and computer science],
        ),
        education-entry(
          title: "International academic exchange",
          institution: "McGill University, Canada",
          timeframe: "2025 - now",
          [Focused on systems and control, electronics and photonics, products and production and discovering a new culture],
        ),
      ),
    )

    section(
      "Academic Projects",
      {
        project-entry(
          title: "FlyForce",
          repo: "daniel-roulin-epfl/FlyForce",
          body: [
            The FlyForce project focused on developing a fully flexure-based mechanism capable of measuring the dimensions of mechanical components through stylus-based probing. The work required frequent iteration between the mechanical design and its underlying mathematical model, making the project both demanding and intellectually rewarding.
          ],
        )

        project-entry(
          title: "Microrecif",
          repo: "daniel-roulin-epfl/Microrecif",
          body: [
            This project was to create a simulation of life in a drop of water. It was my first encounter with C++   and I learned how to use it for object oriented programming and native UIs using GTK.
          ],
        )

        project-entry(
          title: "Icarus",
          repo: "EPFLRocketTeam/2024_I_AV_SW_MAIN_CODE_RPI",
          body: [
            I was part of the Avionics team of the Icarus project for the EPFL Rocket Team. The aim of the project was to create an actively controlled rocket, similar to SpaceX boosters. My responsability was to administer the algorithm running on our two microcontrollers, a Teensy and a Raspberry Pi, to ensure real-time execution and communication. This taught me real-time C++ and Arduino programming and the UART protcol.
          ],
        )

        project-entry(
          title: "Waypoint",
          repo: "WaypointOrg/Waypoint",
          space-below: 0em,
          body: [
            In this project, we set out to build a compact multiplayer gaming platform running on a Raspberry Pi, designed to host its own local Wi-Fi network so that nearby players could easily connect and play together without requiring any existing infrastructure. I learned how to make games using C\# and Unity, how to manage a RaspberryPi and how Wi-Fi worked at a lower level.

          ],
        )
      },
    )

    section(
      "Personal Projects",
      {
        project-entry(
          title: "Dadabot",
          repo: "daniel-roulin/dadabot-website-2",
          body: [
            Dadabot is a tool to automatically fetch  answers to physics problems from the textbook. However, what started as a simple Discord bot quickly turned into a fully featured Svelte website. This was my first ral project, because I had a small regular userbase consisting of my classmates. It taught me how to run and maintain software in the long run.
          ],
        )

        project-entry(
          title: "Codea Projects",
          repo: "daniel-roulin/Codea-Projects",
          body: [
            Codea is an app to create small apps in Lua, similar to Processing and P5JS. I used it extensively since I discovered it in middle school to create small games and intersting UI. My passion for this app lies in its simplicity, meaning that you don't get lost in documentation and have to code everything from scratch. I discover coding in this app, and I still make small projects using it from time to time when I'm stuck without Internet connection.
          ],
        )

        project-entry(
          title: "Electronics Repair",
          body: [
            A recent hobby of mine is electronics repairs. I've replaced my iPhone battery, its back camera and my laptop battery as well as its keyboard. I really like to make my electronics last longer and reduce e-waste while learning how they work and learning new skills.
          ],
        )

        project-entry(
          title: "Linux experience",
          body: [
            I daily drive Ubuntu on my laptop since 2020 and I planning to switch to Arch Linux in the near future. I also learned to manage a server as I used an old laptop running Debian to self-host the dadabot website and discord bot as well as a minecraft server and a few simple python scripts to automate everyday tasks.
          ],
        )
      },
    )

    v(1fr)
    set align(right)

    grid(
      columns: 2,
      gutter: 0.75em,
      align: horizon,
      [_The code for this resume is freely available online here:_], github-link("daniel-roulin/resume"),
    )
  },
)
