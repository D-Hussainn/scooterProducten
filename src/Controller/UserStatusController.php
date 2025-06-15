<?php

namespace App\Controller;

use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class UserStatusController extends AbstractController
{
    #[Route('/user/status', name: 'app_user_status')]
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {

        // Fetch only the purchases belonging to the logged-in user
        $orders = $entityManager->getRepository(Purchase::class)
            ->createQueryBuilder('p')
            ->leftJoin('p.pizzaPurchases', 'pp') // ✅ Correct: "pizzaPurchases"
            ->addSelect('pp')
            ->leftJoin('pp.pizza', 'pz') // ✅ Join with Pizza entity
            ->addSelect('pz')
            ->where('p.email = :userEmail') // Assuming orders are linked to user email
            ->setParameter('userEmail', $this->getUser()->getEmail())
            ->getQuery()
            ->getResult();

        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('user_status/user_status.html.twig', [
            'controller_name' => 'UserStatusController',
            'shoppingCart'=>$shoppingCart,
            'orders' => $orders,
        ]);
    }
}
