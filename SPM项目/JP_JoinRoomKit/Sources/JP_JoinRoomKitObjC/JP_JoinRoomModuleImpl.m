//
//  JP_JoinRoomModuleImpl.m
//  JP_JoinRoomKit（OC 子模块）
//

#import "JP_JoinRoomModuleImpl.h"
#import "Controllers/JP_JoinRoomAnimationViewController.h"

@interface JP_JoinRoomModuleImpl ()
@property (nonatomic, strong) JP_JoinRoomAnimationViewController *animationVC;
@end

@implementation JP_JoinRoomModuleImpl

- (UIViewController *)animationViewControllerWithFrame:(CGRect)frame {
    if (!self.animationVC) {
        self.animationVC = [[JP_JoinRoomAnimationViewController alloc] init];
    }
    self.animationVC.view.frame = frame;
    return self.animationVC;
}

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^)(void))completion {
    if (!self.animationVC) {
        self.animationVC = [[JP_JoinRoomAnimationViewController alloc] init];
    }
    [self.animationVC playAnimationWithUsername:username duration:duration completion:completion];
}

@end
