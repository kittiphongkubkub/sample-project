using Microsoft.AspNetCore.Mvc;
using ProductApi.Models;
using ProductApi.Services;

namespace ProductApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AppUsersController : ControllerBase
    {
        private readonly IAppuserService _service;

        public AppUsersController(IAppuserService service)
        {
            _service = service;
        }

        // GET: api/AppUsers
        [HttpGet]
        public ActionResult<IEnumerable<Appuser>> GetAll()
        {
            return Ok(_service.GetAll());
        }

        // GET: api/AppUsers/1
        [HttpGet("{id}")]
        public ActionResult<Appuser> GetById(int id)
        {
            var user = _service.GetById(id);

            if (user == null)
                return NotFound();

            return Ok(user);
        }

        // POST: api/AppUsers
        [HttpPost]
        public ActionResult<Appuser> Create(Appuser user)
        {
            var created = _service.Create(user);

            return CreatedAtAction(
                nameof(GetById),
                new { id = created.Id },
                created
            );
        }

        // PUT: api/AppUsers/1
        [HttpPut("{id}")]
        public IActionResult Update(int id, Appuser user)
        {
            var success = _service.Update(id, user);

            if (!success)
                return NotFound();

            return NoContent();
        }

        // DELETE: api/AppUsers/1
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var success = _service.Delete(id);

            if (!success)
                return NotFound();

            return NoContent();
        }
    }
}