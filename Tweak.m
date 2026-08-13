#import <UIKit/UIKit.h>

@interface NovaPlusUI : UIView
@property (nonatomic, strong) UIView *container;
@end

@implementation NovaPlusUI
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { [self setupUI]; }
    return self;
}
- (void)setupUI {
    self.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.6];
    _container = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 300, 420)];
    _container.center = self.center;
    _container.backgroundColor = [UIColor blackColor];
    _container.layer.cornerRadius = 20;
    _container.layer.borderWidth = 2;
    _container.layer.borderColor = [UIColor purpleColor].CGColor;
    _container.clipsToBounds = YES;
    [self addSubview:_container];
    UIImageView *iconView = [[UIImageView alloc] initWithFrame:CGRectMake(100, 20, 100, 100)];
    NSString *narutoURL = @"https://i.pinimg.com/originals/27/e1/3b/27e13b4c1374528148c310c223c6838b.jpg";
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        NSData *data = [NSData dataWithContentsOfURL:[NSURL URLWithString:narutoURL]];
        if (data) { dispatch_async(dispatch_get_main_queue(), ^{ iconView.image = [UIImage imageWithData:data]; }); }
    });
    iconView.layer.cornerRadius = 50;
    iconView.layer.borderWidth = 2;
    iconView.layer.borderColor = [UIColor whiteColor].CGColor;
    iconView.clipsToBounds = YES;
    iconView.contentMode = UIViewContentModeScaleAspectFill;
    [_container addSubview:iconView];
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 130, 300, 35)];
    titleLabel.text = @"Nova Plus";
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = [UIFont boldSystemFontOfSize:26];
    [_container addSubview:titleLabel];
    UILabel *descLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 165, 300, 25)];
    descLabel.text = @"احسان بلس";
    descLabel.textColor = [UIColor lightGrayColor];
    descLabel.textAlignment = NSTextAlignmentCenter;
    descLabel.font = [UIFont systemFontOfSize:16];
    [_container addSubview:descLabel];
    CGFloat btnY = 205;
    UIButton *btn1 = [self createButton:@"قناتي الرسمية" y:btnY color:[UIColor purpleColor]];
    [btn1 addTarget:self action:@selector(openChan) forControlEvents:UIControlEventTouchUpInside];
    [_container addSubview:btn1];
    UIButton *btn2 = [self createButton:@"تواصل معي" y:btnY + 55 color:[UIColor purpleColor]];
    [btn2 addTarget:self action:@selector(openDev) forControlEvents:UIControlEventTouchUpInside];
    [_container addSubview:btn2];
    UIButton *btn3 = [self createButton:@"دخول | ENTER" y:btnY + 110 color:[UIColor whiteColor]];
    [btn3 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [btn3 addTarget:self action:@selector(dismiss) forControlEvents:UIControlEventTouchUpInside];
    [_container addSubview:btn3];
}
- (UIButton *)createButton:(NSString *)title y:(CGFloat)y color:(UIColor *)color {
    UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(25, y, 250, 45)];
    [btn setTitle:title forState:UIControlStateNormal];
    btn.backgroundColor = color;
    btn.layer.cornerRadius = 10;
    btn.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    return btn;
}
- (void)openChan { [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://t.me/Novaplus1"] options:@{} completionHandler:nil]; }
- (void)openDev { [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://t.me/mmm17am"] options:@{} completionHandler:nil]; }
- (void)dismiss { [UIView animateWithDuration:0.3 animations:^{ self.alpha = 0; } completion:^(BOOL f){ [self removeFromSuperview]; }]; }
@end

static void __attribute__((constructor)) initializeNovaPlus() {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIWindow *window = nil;
        if (@available(iOS 13.0, *)) {
            for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
                if (scene.activationState == UISceneActivationStateForegroundActive) {
                    for (UIWindow *w in scene.windows) { if (w.isKeyWindow) { window = w; break; } }
                }
            }
        } else { window = [UIApplication sharedApplication].keyWindow; }
        if (window) {
            NovaPlusUI *ui = [[NovaPlusUI alloc] initWithFrame:window.bounds];
            [window addSubview:ui];
        }
    });
}
