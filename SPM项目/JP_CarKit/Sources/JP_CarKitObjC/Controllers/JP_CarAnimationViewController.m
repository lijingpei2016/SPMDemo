//
//  JP_CarAnimationViewController.m
//  JP_CarKit（OC 子模块）
//

#import "JP_CarAnimationViewController.h"

@interface JP_CarAnimationViewController ()
@property (nonatomic, strong) UILabel *animationLabel;
@end

@implementation JP_CarAnimationViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
}

- (void)setupUI {
    self.view.backgroundColor = UIColor.clearColor;
    self.view.userInteractionEnabled = NO;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.animationLabel.superview) {
        self.animationLabel.center = CGPointMake(CGRectGetMidX(self.view.bounds), CGRectGetMidY(self.view.bounds));
    }
}

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^)(void))completion {
    [self.animationLabel removeFromSuperview];
    self.animationLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 300, 50)];
    self.animationLabel.text = [NSString stringWithFormat:@"🚗 %@ 开车进入房间", username];
    self.animationLabel.textAlignment = NSTextAlignmentCenter;
    self.animationLabel.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.7];
    self.animationLabel.textColor = UIColor.whiteColor;
    self.animationLabel.layer.cornerRadius = 8;
    self.animationLabel.layer.masksToBounds = YES;
    self.animationLabel.userInteractionEnabled = NO;
    [self.view addSubview:self.animationLabel];
    self.animationLabel.center = CGPointMake(CGRectGetMidX(self.view.bounds), CGRectGetMidY(self.view.bounds));
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(duration * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.animationLabel removeFromSuperview];
        self.animationLabel = nil;
        if (completion) { completion(); }
    });
}

@end
