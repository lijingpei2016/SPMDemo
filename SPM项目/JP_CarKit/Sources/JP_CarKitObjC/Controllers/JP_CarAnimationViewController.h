//
//  JP_CarAnimationViewController.h
//  JP_CarKit — 覆盖层动画（Controllers）
//

#import <UIKit/UIKit.h>

@interface JP_CarAnimationViewController : UIViewController

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^ _Nullable)(void))completion;

@end
