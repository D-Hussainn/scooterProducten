<?php

namespace App\Controller;

use App\Entity\Purchase;
use App\Form\UserType;
use App\Repository\ProductsRepository;
use App\Repository\PurchaseRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\Security\Core\Security;
class UserStatusController extends AbstractController
{
    #[Route('/user/status', name: 'app_user_status')]
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        // Get the logged-in user (modify based on your authentication setup)
        $user = $this->getUser();

        $orders = $entityManager->getRepository(Purchase::class)
            ->createQueryBuilder('p')
            ->leftJoin('p.purchaseLines', 'pp') // this must match your Purchase entity property name
            ->addSelect('pp')
            ->leftJoin('pp.product', 'pz') // assuming 'product' is the correct property name in PurchaseLine
            ->addSelect('pz')
            ->where('p.user = :user') // ✅ Correct way to filter by user
            ->setParameter('user', $user)
            ->getQuery()
            ->getResult();




        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('user_status/user_status.html.twig', [
            'controller_name' => 'UserStatusController',
            'shoppingCart'=>$shoppingCart,
            'orders'=>$orders,
            'products' => $productsRepository->findAll(),
            'purchase' => $purchaseRepository->findAll(),

        ]);
    }

    private Security $security;

    public function __construct(Security $security)
    {
        $this->security = $security;
    }
    #[Route('/user/acount', name: 'app_account')]
    public function account(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $orders = $entityManager->getRepository(Purchase::class)->findAll();
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        // Get the currently logged-in user
        $user = $this->security->getUser();

        if (!$user) {
            throw $this->createAccessDeniedException('You must be logged in to access this page');
        }

        // Ensure the user has a default profile picture if none exists

        // Create the form with the existing user data
        $form = $this->createForm(UserType::class, $user);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {


            $entityManager->persist($user);
            $entityManager->flush();

            $this->addFlash('success', 'User updated successfully!');

            return $this->redirectToRoute('app_user_status');
        }
        return $this->render('user_status/account.html.twig', [
            'controller_name' => 'UserStatusController',
            'shoppingCart'=>$shoppingCart,
            'orders'=>$orders,
            'form' => $form->createView(),
            'user' => $user,

        ]);
    }

}
