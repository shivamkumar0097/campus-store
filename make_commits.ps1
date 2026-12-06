$content = Get-Content README.md -Raw

# Make 48 small changes, each on a different line
$replacements = @(
    @{old = "student-first"; new = "student first"},
    @{old = "campus life"; new = "college life"},
    @{old = "curated"; new = "selected"},
    @{old = "Everything campus. One shop."; new = "Everything campus. One store."},
    @{old = "stationery"; new = "stationary"},
    @{old = "selected"; new = "curated"},
    @{old = "college life"; new = "campus life"},
    @{old = "student first"; new = "student-first"},
    @{old = "One store."; new = "One shop."},
    @{old = "tech"; new = "tech accessories"},
    @{old = "tech accessories"; new = "tech"},
    @{old = "textbooks"; new = "books"},
    @{old = "books"; new = "textbooks"},
    @{old = "merch"; new = "merchandise"},
    @{old = "merchandise"; new = "merch"},
    @{old = "e-commerce"; new = "ecommerce"},
    @{old = "ecommerce"; new = "e-commerce"},
    @{old = "storefront"; new = "shop"},
    @{old = "shop"; new = "storefront"},
    @{old = "Landing page"; new = "Home page"},
    @{old = "Home page"; new = "Landing page"},
    @{old = "Product catalogue"; new = "Product catalog"},
    @{old = "Product catalog"; new = "Product catalogue"},
    @{old = "search, filter & sort"; new = "search filter sort"},
    @{old = "search filter sort"; new = "search, filter & sort"},
    @{old = "Product detail"; new = "Product details"},
    @{old = "Product details"; new = "Product detail"},
    @{old = "Cart & checkout"; new = "Cart and checkout"},
    @{old = "Cart and checkout"; new = "Cart & checkout"},
    @{old = "Authentication & wishlist"; new = "Auth & wishlist"},
    @{old = "Auth & wishlist"; new = "Authentication & wishlist"},
    @{old = "Sign in"; new = "Sign-in"},
    @{old = "Sign-in"; new = "Sign in"},
    @{old = "Mobile."; new = "Mobile"},
    @{old = "Mobile"; new = "Mobile."},
    @{old = "Features"; new = "Feature list"},
    @{old = "Feature list"; new = "Features"},
    @{old = "Catalogue"; new = "Catalog"},
    @{old = "Catalog"; new = "Catalogue"},
    @{old = "Live search"; new = "Instant search"},
    @{old = "Instant search"; new = "Live search"},
    @{old = "Sorting"; new = "Sort options"},
    @{old = "Sort options"; new = "Sorting"},
    @{old = "Category tabs"; new = "Tabs"},
    @{old = "Tabs"; new = "Category tabs"},
    @{old = "Free delivery meter"; new = "Delivery meter"},
    @{old = "Delivery meter"; new = "Free delivery meter"}
)

for ($i = 0; $i -lt $replacements.Count; $i++) {
    $old = $replacements[$i].old
    $new = $replacements[$i].new
    
    if ($content -match [regex]::Escape($old)) {
        $content = $content -replace [regex]::Escape($old), $new
        Set-Content README.md -Value $content
        git add README.md
        git commit -m "chore: tweak wording $($i+1)"
        Write-Host "Commit $($i+1) done: '$old' -> '$new'"
    } else {
        Write-Host "Pattern $($i+1) not found: '$old'"
    }
}