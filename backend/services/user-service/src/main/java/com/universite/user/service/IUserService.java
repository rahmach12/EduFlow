package com.universite.user.service;

import com.universite.user.dto.UserDTO;
import java.util.List;
import java.util.Optional;

public interface IUserService {
    List<UserDTO> getAllUsers();

    Optional<UserDTO> getUserById(Long id);

    Optional<UserDTO> getUserByEmail(String email);

    UserDTO createUser(UserDTO userDTO);

    UserDTO updateUser(Long id, UserDTO userDTO);

    void deleteUser(Long id);
}
