<?php

namespace App\Controller;

use App\Entity\Purchase;
use App\Form\CheckoutType;
use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\HttpFoundation\Session\SessionInterface;
use Symfony\Component\Routing\Annotation\Route;

class CheckoutController extends AbstractController
{
    #[Route('/checkout', name: 'app_checkout')]
    public function index(Request $request, SessionInterface $session, EntityManagerInterface $entityManager, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        //this part send the will send product to the purchase table
        $order= new Purchase();
        //you need to add the name of the table
        $form = $this->createForm(CheckoutType::class,$order);

        if ($this->getUser()) {
            $user = $this->getUser(); // Get logged-in user

            // Set form data to logged-in user's info
            $form->get('firstName')->setData($user->getFirstName());
            $form->get('lastName')->setData($user->getLastName());
            $form->get('phoneNumber')->setData($user->getPhoneNumber());
            $form->get('email')->setData($user->getEmail());
            $form->get('address')->setData($user->getAddress());
            $form->get('zipp_code')->setData($user->getZipCode());
        }

        $form=$form->handleRequest($request);
        if ($form->isSubmitted() && $form->isValid()) {
            $order=$form->getData();
            $order->setDate(new \DateTime());
            $order->setStatus("We have received your order");
            if ($this->getUser()) {
                $order->setUser($this->getUser()); // <-- ADD THIS LINE
            }
            foreach ($shoppingCart as $productline) {
                $order->addPurchaseLine($productline);
                $entityManager->persist($productline);
            }
            $entityManager->persist($order);
            $entityManager->flush();
            $cartSessionStorage->clearShoppingCart();
            $this->addFlash('success', 'Your order has been placed!');
            return $this->redirectToRoute('app_main');
        }

        return $this->render('checkout/index.html.twig', [
            'form' => $form->createView(),
            'shoppingCart'=>$shoppingCart,
            'amount'=>$cartSessionStorage->getNumberOfProductInCart(),
            'totalPrice'=>$cartSessionStorage->getTotalPrice(),

        ]);
    }
}
