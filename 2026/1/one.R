readList <- function(f) {
    nums <- sort(table(read.table(f)))
    return(nums)
}

getTop3Prod <- function(f) {
    pr <- prod(as.integer(names(f[1:3])))
    return (pr)
}

main <- function() {
    ld <- readList("input.txt")
    revL <- rev(ld)
    cat("A: ",getTop3Prod(revL),"\n")
    cat("B: ",getTop3Prod(ld),"\n")
}
main()
