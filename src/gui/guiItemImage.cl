// Luanti Pure Cluster Port
// guiItemImage: 2D/3D Item preview icon element

struct GUIItemImage:
    x: int
    y: int
    w: int
    h: int
    item_name: string
    label: string
    is_visible: bool

fn create_item_image(x: int, y: int, w: int, h: int, item_name: string, label: string) -> GUIItemImage:
    return GUIItemImage(
        x: x,
        y: y,
        w: w,
        h: h,
        item_name: item_name,
        label: label,
        is_visible: true
    )

fn item_image_set_item(img: mut GUIItemImage, item_name: string):
    img.item_name = item_name

fn item_image_set_label(img: mut GUIItemImage, label: string):
    img.label = label
