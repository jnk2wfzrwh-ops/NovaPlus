#import <UIKit/UIKit.h>

@interface NovaPlusUI : UIView
@end

@implementation NovaPlusUI
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) { [self setupUI]; }
    return self;
}
- (void)setupUI {
    self.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.6];
    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 300, 420)];
    container.center = self.center;
    container.backgroundColor = [UIColor blackColor];
    container.layer.cornerRadius = 20;
    container.layer.borderWidth = 2;
    container.layer.borderColor = [UIColor purpleColor].CGColor;
    [self addSubview:container];
    
    UIImageView *icon = [[UIImageView alloc] initWithFrame:CGRectMake(100, 20, 100, 100)];
    NSString *url = @"https://i.pinimg.com/originals/27/e1/3b/27e13b4c1374528148c310c223c6838b.jpg";
    dispatch_async(dispatch_get_global_queue(0,0), ^{
        NSData *data = [NSData dataWithContentsOfURL:[NSURL URLWithString:url]];
        if (data) dispatch_async(dispatch_get_main_queue(), ^{ icon.image = [UIImage imageWithData:data]; });
    });
    icon.layer.cornerRadius = 50;
    icon.clipsToBounds = YES;
    [container addSubview:icon];

    UILabel *t = [[UILabel alloc] initWithFrame:CGRectMake(0, 130, 300, 40)];
    t.text = @"Nova Plus";
    t.textColor = [UIColor whiteColor];
    t.textAlignment = NSTextAlignmentCenter;
    t.font = [UIFont boldSystemFontOfSize:26];
    [container addSubview:t];

    UILabel *d = [[UILabel alloc] initWithFrame:CGRectMake(0, 170, 300, 30)];
    d.text = @"احسان بلس";
    d.textColor = [UIColor lightGrayColor];
    d.textAlignment = NSTextAlignmentCenter;
    [container addSubview:d];

    UIButton *b1 = [[UIButton alloc] initWithFrame:CGRectMake(25, 210, 250, 45)];
    [b1 setTitle:@"قناتي الرسمية" forState:UIControlStateNormal];
    b1.backgroundColor = [UIColor purpleColor];
    b1.layer.cornerRadius = 10;
    [b1 addTarget:self action:@selector(c) forControlEvents:UIControlEventTouchUpInside];
    [container addSubview:b1];

    UIButton *b2 = [[UIButton alloc] initWithFrame:CGRectMake(25, 265, 250, 45)];
    [b2 setTitle:@"تواصل معي" forState:UIControlStateNormal];
    b2.backgroundColor = [UIColor purpleColor];
    b2.layer.cornerRadius = 10;
    [b2 addTarget:self action:@selector(dv) forControlEvents:UIControlEventTouchUpInside];
    [container addSubview:b2];

    UIButton *b3 = [[UIButton alloc] initWithFrame:CGRectMake(25, 320, 250, 45)];
    [b3 setTitle:@"ENTER" forState:UIControlStateNormal];
    b3.backgroundColor = [UIColor whiteColor];
    [b3 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    b3.layer.cornerRadius = 10;
    [b3 addTarget:self action:@selector(cl) forControlEvents:UIControlEventTouchUpInside];
    [container addSubview:b3];
}
- (void)c { [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://t.me/Novaplus1"] options:@{} completionHandler:nil]; }
- (void)dv { [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://t.me/mmm17am"] options:@{} completionHandler:nil]; }
- (void)cl { [self removeFromSuperview]; }
@end

static void __attribute__((constructor)) in() {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        UIWindow *w = nil;
        for (UIWindowScene* s in [UIApplication sharedApplication].connectedScenes)
            if (s.activationState == UISceneActivationStateForegroundActive)
                for (UIWindow* win in s.windows) if (win.isKeyWindow) w = win;
        if (w) [w addSubview:[[NovaPlusUI alloc] initWithFrame:w.bounds]];
    });
}
