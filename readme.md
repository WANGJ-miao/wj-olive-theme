# Olive Theme

a green~ and comfortable theme created by wj. 

# Screen Shot

![screen-shot](https://github.com/user-attachments/assets/8fe158a3-628f-484c-a3cb-88ffeffbaf56)

*嘿嘿, 图片竟然不用放进仓库里, 而是直接通过issue直接交给github接管, 方便~*

# Install

Download the theme somewhere, like ~/.emacs.d/themes/

``` bash
git clone https://github.com/WANGJ-miao/wj-olive-theme.git
```

add the theme path in ~/.emacs.d/init.el

``` emacs-lisp
(add-to-list 'custom-theme-load-path "path/to/wj-olive-theme/")
```

load the theme

``` emacs-lisp
M: (load-theme 'wj-olive t)
```

can be placed in init.el

``` emacs-lisp
;; in init.el
(load-theme 'wj-olive t)
```
