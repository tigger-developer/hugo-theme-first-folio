# shellcheck shell=bash
# ABOUTME: Masonry and carousel panels link their full non-interactive surface to the article.
# ABOUTME: Panel links have accessible names while existing title and read-more links remain.

run_test() {
    local build page masonry_cards masonry_links carousel_cards carousel_links
    if ! build=$(build_examplesite); then
        return 1
    fi
    page="$build/index.html"

    masonry_cards=$(htmlq -f "$page" '.masonry-grid .masonry-item' | grep -c '<article')
    masonry_links=$(htmlq -f "$page" '.masonry-grid .masonry-item > a.masonry-panel-link[href]' | grep -c 'masonry-panel-link')
    carousel_cards=$(htmlq -f "$page" '.carousel-card' | grep -c '<article')
    carousel_links=$(htmlq -f "$page" '.carousel-card > a.masonry-panel-link[href]' | grep -c 'masonry-panel-link')

    [[ "$masonry_links" -eq "$masonry_cards" ]] || return 1
    [[ "$carousel_links" -eq "$carousel_cards" ]] || return 1
    [[ -z "$(htmlq -f "$page" 'a.masonry-panel-link:not([aria-label^="Read article:"])')" ]] || return 1
    [[ -n "$(htmlq -f "$page" '.masonry-item.has-image .masonry-content a.header-interactive[href]')" ]] || return 1
    [[ -n "$(htmlq -f "$page" '.masonry-item.has-image .masonry-content a.read-more-btn[href]')" ]] || return 1
    [[ -z "$(htmlq -f "$page" '.masonry-author a, .masonry-section a')" ]]
}
