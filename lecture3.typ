
#import "@local/my-callout:0.1.0":*
#import "@preview/xyznote:0.4.0": *
#set image(height:200pt)
#show: xyznote.with(
  title: "ucb ee151",
  author: "fusang",
  abstract: "digital integrated circuit",
  createtime: "2025.9.30",
  lang: "zh",
  bibliography-style: "ieee",
  //preface: [], //Annotate this line to delete the preface page.
  //bibliography-file: bibliography("refs.bib"), //Annotate this line to delete the bibliography page.
)


=
=
=  Metrics & Verilog
== design tradeoff

- power
- low cost 
- high performance


=== from analog to logic 

==== noise margins
#figure(image("assets/noise margins.png"),caption:"noise margins")


==== regenerative property

- ensures that a disturbed signal gradually converges back to one  of the nominal voltage levels after passing through a number of logical stage 
- look for a sharp transition in voltage transfer characteristics

#figure(image("assets/regenerative property.png"),caption:"regenerative property")


=== cost 

- none-recurring costs
- recurring costs 


// #term[Die Yield]
// #term[Chiplet]

As the area of the chip grows,the die yield declined. So,the chiplet tech has been adopted.\

#note[
  
  the summary of chiplet:\
  - strengths:higher yield ,higher reuse
  - weaknesses:assemble, extra i-o interface,higher latency,lower bandwidth density
]

=== performance 

- throughput
- latency

=== digital logic delay
#figure(image("assets/digital_logic_delay.png"),caption:"")


=== energy and power


== verilog 

hardware #highlight("description" ) language:
- verilog
- vhdl
- systemverilog 
- bluespec
- chisel


#figure(image("assets/logic_synthesis.png",height: 200pt),caption:"logic synthesis")



=== two way to describe module

- structural verilog 
#figure(image("assets/structure ex.png"),caption:"")
- behavioral verilog 
=== example

#figure(image("assets/verilog example to begin.png"),caption:"")


= verilog II


== verilog operator
#figure(image("assets/operator.png"),caption:"")


== noncontinuous assignment

#figure(image("assets/noncontinuous.png"),caption:"")


#note[
  Could i turn the case statement to nested if ?\
Take the mux as a example.when we use case,it would be synthesised as a n-bit mux.When we use if,it would be synthesised as a series-wound 2-bit mux.
]

== generate

#figure(image("assets/generate.png"),caption:"")





#example[]
#image("assets/verilog_ex_1.png")

== sequential logic 

#image("assets/sequential_logic.png")

=== timing 
#image("assets/flip-flop.png") 

#note[
  every hardware has delay.Even high to low and low to high have different delay.
]

=== register
#image("assets/register.png")

=== statement in verilog 
#image("assets/statement_in_verilog.png")

== summary 

#image("assets/summary_always.png")


= combinational logic 

== Blocking vs. Non-blocking assignment

#image("assets/blocking_non-blocking.png")

#note[First understand the circuit you want when
figure out how to code it in verilog]

== introduction
#image("assets/combine_introduction.png")


differnet ways to display:
- boolean
- true table 
- gate representation


#example[]
#image("assets/4-bit-adder.png")
#note[make your design more muduler]

== laws of boolean 
#image("assets/laws_of_boolean.png")

=== DeMorgan's law 
#image("assets/DeMorgan.png")

#note[
  It is useful to use DeMorgan's law to transfor and,or to nand,nor like cmos
]

#example[]
#image("assets/demorgan_ex.png")

== canonical forms
#image("assets/canonical_forms.png")

#note[
  two useful boolean
  - $x+x'y=x+y$
  - x+y z=(x+y)(x+z)
]

= combinational logic 2

== Karnaugh Map 

=== circle 1
#image("assets/karnaugh.png")
#image("assets/kmap.png")

=== circle 0

#image("assets/kmap1.png")


== sequential logic 

#image("assets/6_sequential.png")

=== fsm 
#image("assets/6_fsm.png")

#example[]
#image("assets/6_cat_fsm.png")
#image("assets/6_fsm_transform.png")

=== fsm desgin process 
#image("assets/6_fsm_design.png")


=== Moore vs. Mealy

#image("assets/moore_mealy.png")