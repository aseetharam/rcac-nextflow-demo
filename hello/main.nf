// hello/main.nf
// A minimal Nextflow pipeline for the Genomics Exchange workshop.
// Demonstrates channels, processes, and the workflow block.
//
// Usage:  nextflow run ./hello
//         nextflow run ./hello --greeting "Howdy"

params.greeting = "Hello"

process SAY_HELLO {
    debug true

    input:
    val(name)

    output:
    stdout

    script:
    """
    echo '${params.greeting}, ${name}!'
    """
}

workflow {
    Channel.of("world", "Nextflow", "nf-core") | SAY_HELLO
}
