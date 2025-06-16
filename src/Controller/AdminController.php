<?php

namespace App\Controller;

use App\Entity\Purchase;
use App\Repository\ProductsRepository;
use App\Repository\PurchaseRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class AdminController extends AbstractController
{
    #[Route('/admin', name: 'app_admin')]
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        $orders = $entityManager->getRepository(Purchase::class)->findAll();
        return $this->render('admin/admin.html.twig', [
            'controller_name' => 'AdminController',
            'orders'=>$orders,
            'products' => $productsRepository->findAll(),
            'purchase' => $purchaseRepository->findAll(),
        ]);
    }
}
