<?php

namespace App\Form;

use App\Entity\User;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\FileType;
use Symfony\Component\Form\Extension\Core\Type\NumberType;
use Symfony\Component\Form\Extension\Core\Type\TextareaType;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Validator\Constraints\File;
use Symfony\Component\Form\CallbackTransformer;

class UserType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('email', TextType::class, [
                'label' => 'email Name',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter email']
            ])
            ->add('firstName', TextType::class, [
                'label' => 'firstName',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter first name']
            ])
            ->add('lastName', TextType::class, [
                'label' => 'lastName',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter last name']
            ])
            ->add('phoneNumber', NumberType::class, [
                'label' => 'phoneNumber',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter phonenumber'],

            ])
            ->add('address', TextType::class, [
                'label' => 'address',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter address']
            ])
            ->add('zip_code', TextType::class, [
                'label' => 'zip_code',
                'attr' => ['class' => 'form-control', 'placeholder' => 'Enter zip code']
            ])
            ->add('roles', ChoiceType::class, [
                'label' => 'Role',
                'choices' => [
                    'User' => 'ROLE_USER',
                    'Admin' => 'ROLE_ADMIN',
                    'Medewerker' => 'ROLE_ASSISTANT',
                ],
                'expanded' => false,  // false = dropdown
                'multiple' => false,  // only one can be selected
                'attr' => ['class' => 'form-control'],
            ]);
        $builder->get('roles')
            ->addModelTransformer(new CallbackTransformer(
                function ($rolesArray) {
                    // transform the array to a single string (first role)
                    return $rolesArray[0] ?? null;
                },
                function ($rolesString) {
                    // transform the string back to an array
                    return [$rolesString];
                }
            ));
    }



    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => User::class,
        ]);
    }
}
