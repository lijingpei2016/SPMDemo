//
//  JP_CarModuleImpl.m
//  JP_CarKit（OC 子模块）
//

#import "JP_CarModuleImpl.h"
#import "Controllers/JP_CarAnimationViewController.h"

@interface JP_CarModuleImpl ()
@property (nonatomic, strong) JP_CarAnimationViewController *animationVC;
@end

@implementation JP_CarModuleImpl

- (UIViewController *)animationViewControllerWithFrame:(CGRect)frame {
    if (!self.animationVC) {
        self.animationVC = [[JP_CarAnimationViewController alloc] init];
    }
    self.animationVC.view.frame = frame;
    return self.animationVC;
}

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^)(void))completion {
    if (!self.animationVC) {
        self.animationVC = [[JP_CarAnimationViewController alloc] init];
    }
    [self.animationVC playAnimationWithUsername:username duration:duration completion:completion];
}

@end
